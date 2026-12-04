import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

import '../../core/aws/sigv4_signer.dart';
import '../../core/config/network_config.dart';
import '../../models/activity_detection_model.dart';
import '../../models/fall_alert_model.dart';
import '../../models/haptic_command_model.dart';
import '../../models/studio_command_model.dart';
import '../../models/studio_session_model.dart';
import '../auth/auth_service.dart';
import '../auth/iot_credentials_repository.dart';
import 'mqtt_identity_resolver.dart';
import 'mqtt_message_router.dart';
import 'mqtt_reconnect_scheduler.dart';

typedef MqttLogCallback = void Function(String message, {bool isError});

/// Dedicated MQTT gateway service to AWS IoT Core (WSS SigV4 Port 443).
/// Contract reference: contracts/README.md (Section 3: IoT MQTT Contracts) & contracts/fall_alerting.md
class MqttGatewayService {
  final String deviceId;
  final String? userId;
  final String clientId;
  final IotCredentialsRepository credentialsRepository;
  final AuthService? authService;
  final AuthUser? Function()? authUserProvider;
  final MqttLogCallback? onLog;
  final VoidCallback? onConnectionRestored;
  final VoidCallback? onConnectionLost;

  final MqttIdentityResolver _identityResolver;
  final MqttReconnectScheduler _reconnectScheduler;
  final MqttMessageRouter _messageRouter;

  MqttServerClient? _client;
  String? _effectiveUserId;
  bool _isConnected = false;
  bool _isConnecting = false;
  bool _isDisposed = false;
  StreamSubscription? _updatesSub;

  bool get isConnected =>
      _isConnected &&
      _client != null &&
      _client!.connectionStatus?.state == MqttConnectionState.connected;

  String? get effectiveUserId => _identityResolver.resolveEffectiveUserIdSync(
        cachedUserId: _effectiveUserId,
        configuredUserId: userId,
        authUserProvider: authUserProvider,
        authService: authService,
        credentialsRepository: credentialsRepository,
      );

  Stream<HapticCommandModel> get hapticCommandStream => _messageRouter.hapticCommandStream;
  Stream<StudioCommandModel> get studioCommandStream => _messageRouter.studioCommandStream;
  Stream<FallAlertStatusModel> get fallAlertStatusStream => _messageRouter.fallAlertStatusStream;

  /// Generates a cryptographically random 8-character hexadecimal nonce for MQTT session scoping.
  static String generateSessionNonce() => MqttIdentityResolver.generateSessionNonce();

  MqttGatewayService({
    required this.deviceId,
    this.userId,
    required this.credentialsRepository,
    this.authService,
    this.authUserProvider,
    String? clientId,
    this.onLog,
    this.onConnectionRestored,
    this.onConnectionLost,
    MqttIdentityResolver? identityResolver,
    MqttReconnectScheduler? reconnectScheduler,
    MqttMessageRouter? messageRouter,
  })  : _identityResolver = identityResolver ?? MqttIdentityResolver(),
        _reconnectScheduler = reconnectScheduler ?? MqttReconnectScheduler(),
        _messageRouter = messageRouter ?? MqttMessageRouter(),
        clientId = clientId ??
            (userId != null && userId.isNotEmpty
                ? 'healthkicks-mobile-$userId-${MqttIdentityResolver.generateSessionNonce()}'
                : '');

  /// Establishes secure MQTT connection to AWS IoT Core via WebSockets SigV4 on port 443.
  Future<bool> connect({MqttLogCallback? onLog}) async {
    final log = onLog ?? this.onLog;
    if (_isDisposed) return false;
    if (_isConnecting) {
      log?.call('MQTT connection negotiation already in progress.', isError: false);
      return false;
    }
    _isConnecting = true;

    _reconnectScheduler.cancel();
    await _teardownExistingClient();

    log?.call('Fetching STS credentials from backend...', isError: false);

    try {
      final creds = await credentialsRepository.fetchCredentials(deviceId: deviceId);
      log?.call(
        'Valid STS credentials obtained (Expires at: ${creds.expiration.toIso8601String()}, Region: ${creds.region})',
        isError: false,
      );

      final signedWssUrl = SigV4Signer.buildSignedWebSocketUrl(credentials: creds);
      log?.call(
        'SigV4 signature generated, connecting via WSS 443 to AWS IoT Core (${creds.iotEndpoint})...',
        isError: false,
      );

      final resolvedUserId = await _identityResolver.resolveConnectUserId(
        credentials: creds,
        configuredUserId: userId,
        authUserProvider: authUserProvider,
        authService: authService,
        credentialsRepository: credentialsRepository,
      );

      if (resolvedUserId == null) {
        log?.call(
          'Connection rejected: no valid userId or session unresolved. Aborting to preserve multi-tenant isolation.',
          isError: true,
        );
        _isConnecting = false;
        return false;
      }

      _effectiveUserId = resolvedUserId;
      final effectiveClientId = _identityResolver.resolveEffectiveClientId(
        configuredClientId: clientId,
        resolvedUserId: resolvedUserId,
      );

      _client = _buildConfiguredClient(
        signedWssUrl: signedWssUrl,
        effectiveClientId: effectiveClientId,
        resolvedUserId: resolvedUserId,
        log: log,
      );

      final status = await _client!.connect();
      _isConnected = status?.state == MqttConnectionState.connected;

      if (_isConnected) {
        _reconnectScheduler.reset();
        _isConnecting = false;
        log?.call('Connected successfully to AWS IoT Core via SigV4 WebSockets.', isError: false);
        _subscribeToCommands();
      } else {
        _isConnecting = false;
        log?.call(
          'AWS IoT Core WSS connection failed: status ${status?.state}, returnCode: ${status?.returnCode}.',
          isError: true,
        );
        _scheduleManagedReconnect();
      }
      return _isConnected;
    } catch (e) {
      _isConnected = false;
      _isConnecting = false;
      log?.call('WebSocket error: $e', isError: true);
      _scheduleManagedReconnect();
      return false;
    }
  }

  Future<void> _teardownExistingClient() async {
    if (_client == null) return;
    try {
      _client!.onDisconnected = null;
      _client!.onAutoReconnect = null;
      _client!.onAutoReconnected = null;
      _client!.disconnect();
    } catch (_) {}
    _client = null;
    await Future<void>.delayed(const Duration(milliseconds: 300));
  }

  MqttServerClient _buildConfiguredClient({
    required String signedWssUrl,
    required String effectiveClientId,
    required String resolvedUserId,
    required MqttLogCallback? log,
  }) {
    final lwtTopic = MqttTopics.userGatewayStatus(resolvedUserId);
    final lwtPayload = jsonEncode({
      'user_uuid': resolvedUserId,
      'user_id': resolvedUserId,
      'state': 'offline',
      'gateway': 'mobile',
    });

    final client = MqttServerClient.withPort(signedWssUrl, effectiveClientId, 443)
      ..websocketProtocols = MqttClientConstants.protocolsSingleDefault
      ..setProtocolV311()
      ..useWebSocket = true
      ..secure = false
      ..keepAlivePeriod = NetworkConfig.mqttKeepAliveSeconds
      ..autoReconnect = false
      ..logging(on: false);

    client.onConnected = () {
      _isConnected = true;
      _reconnectScheduler.reset();
      log?.call('WebSocket connected to AWS IoT Core.', isError: false);
      onConnectionRestored?.call();
    };
    client.onDisconnected = () {
      final returnCode = _client?.connectionStatus?.returnCode;
      final origin = _client?.connectionStatus?.disconnectionOrigin;
      _isConnected = false;
      log?.call(
        'WebSocket disconnected from AWS IoT Core (code: $returnCode, origin: $origin).',
        isError: true,
      );
      onConnectionLost?.call();
      _scheduleManagedReconnect();
    };

    client.connectionMessage = MqttConnectMessage()
        .withClientIdentifier(effectiveClientId)
        .startClean()
        .withWillTopic(lwtTopic)
        .withWillMessage(lwtPayload)
        .withWillQos(MqttQos.atLeastOnce);

    return client;
  }

  void _scheduleManagedReconnect() {
    if (_isDisposed || _isConnecting) return;
    _reconnectScheduler.schedule(
      onScheduled: (delaySec, attempt) {
        onLog?.call(
          'MQTT reconnection scheduled in ${delaySec}s (attempt #$attempt)...',
          isError: false,
        );
      },
      onAttempt: () async {
        if (_isDisposed || _isConnected || _isConnecting) return;
        onLog?.call('Attempting MQTT reconnection...', isError: false);
        await connect();
      },
    );
  }

  void _subscribeToCommands() {
    final hapticTopic = MqttTopics.hapticCommands(deviceId);
    final studioStartTopic = MqttTopics.studioStartCommands(deviceId);
    final uid = effectiveUserId;

    _client?.subscribe(hapticTopic, MqttQos.atLeastOnce);
    _client?.subscribe(studioStartTopic, MqttQos.atLeastOnce);
    if (uid != null && uid.isNotEmpty) {
      final fallStatusTopic = MqttTopics.fallAlertStatus(uid);
      _client?.subscribe(fallStatusTopic, MqttQos.atLeastOnce);
      onLog?.call(
        'Active subscriptions: $hapticTopic, $studioStartTopic & $fallStatusTopic',
        isError: false,
      );
    } else {
      onLog?.call('Active subscriptions: $hapticTopic & $studioStartTopic', isError: false);
    }

    _updatesSub?.cancel();
    _updatesSub = _client?.updates?.listen((List<MqttReceivedMessage<MqttMessage>> messages) {
      for (final msg in messages) {
        final recMessage = msg.payload as MqttPublishMessage;
        final payloadStr = MqttPublishPayload.bytesToStringAsString(
          recMessage.payload.message,
        );
        handleIncomingPayload(msg.topic, payloadStr);
      }
    });
  }

  /// Processes an incoming MQTT message payload on [topic] and dispatches to the corresponding stream.
  @visibleForTesting
  void handleIncomingPayload(String topic, String payloadStr) {
    _messageRouter.dispatch(
      topic: topic,
      payloadStr: payloadStr,
      deviceId: deviceId,
      userId: effectiveUserId,
      onLog: onLog,
    );
  }

  void _publishJson(String topic, Object payload) {
    final builder = MqttClientPayloadBuilder()..addString(jsonEncode(payload));
    _client!.publishMessage(topic, MqttQos.atLeastOnce, builder.payload!);
  }

  /// Publishes a fall alert lifecycle event (`DETECTED`, `CONFIRM`, `CANCEL`, `SMS_STATUS`) to AWS IoT Core (QoS 1).
  /// Topic: `healthkicks/v1/users/{user_id}/events/fall-alert`
  Future<bool> publishFallAlert(
    FallAlertUplinkPayload payload, {
    String? targetUserId,
  }) async {
    final uid = targetUserId ?? effectiveUserId;

    if (!isConnected || _client == null || uid == null || uid.isEmpty) {
      onLog?.call(
        'Unable to publish fall alert (${payload.action}): MQTT not connected or userId missing.',
        isError: false,
      );
      return false;
    }

    try {
      final topic = MqttTopics.fallAlertEvents(uid);
      _publishJson(topic, payload.toJson());
      onLog?.call(
        'Fall alert published to $topic: ${payload.action} (event_id: ${payload.eventId})',
        isError: false,
      );
      return true;
    } catch (e) {
      onLog?.call('Error publishing fall alert: $e', isError: true);
      return false;
    }
  }

  /// Alias for [publishFallAlert].
  Future<bool> publishFallAlertEvent(
    FallAlertUplinkPayload payload, {
    String? targetUserId,
  }) =>
      publishFallAlert(payload, targetUserId: targetUserId);

  /// Publishes an activity detection event to AWS IoT Core (QoS 1).
  Future<void> publishActivityDetection(ActivityDetectionModel detection) async {
    if (!isConnected || _client == null) {
      onLog?.call('Unable to publish detection: MQTT not connected.', isError: false);
      return;
    }

    try {
      final topic = MqttTopics.activityDetections(deviceId);
      _publishJson(topic, detection.toMqttPayload(deviceId));
      onLog?.call(
        'Activity detection published to $topic: ${detection.eventType.toUpperCase()} (${detection.confidencePercent}%)',
        isError: false,
      );
    } catch (e) {
      onLog?.call('Error publishing detection: $e', isError: true);
    }
  }

  /// Publishes reassembled Studio sessions to DynamoDB via AWS IoT Core (QoS 1).
  /// Ensures each batch stays under the 128 KB AWS limit.
  Future<void> publishStudioSession(StudioSessionModel session) async {
    if (!isConnected || _client == null) {
      onLog?.call(
        'Client disconnected during Studio publish. Attempting auto-reconnect...',
        isError: false,
      );
      final connected = await connect(onLog: onLog);
      if (!connected) {
        onLog?.call(
          'MQTT reconnection failed: unable to publish Studio data.',
          isError: true,
        );
        return;
      }
    }

    if (session.readings.isEmpty) {
      onLog?.call(
        'Warning: empty Studio session (0 samples). No batches to publish.',
        isError: true,
      );
      return;
    }

    final topic = MqttTopics.rawTelemetry(deviceId);
    final chunks = session.toMqttBatchPayloads(maxReadingsPerChunk: 500);

    onLog?.call(
      'Starting Studio publish (${session.readings.length} frames on $topic across ${chunks.length} batch(es))...',
      isError: false,
    );

    for (int i = 0; i < chunks.length; i++) {
      final chunk = chunks[i];
      try {
        _publishJson(topic, chunk);
        final readingCount = (chunk['readings'] as List?)?.length ?? 0;
        onLog?.call(
          'Batch ${i + 1}/${chunks.length} published successfully ($readingCount frames)',
          isError: false,
        );
      } catch (e) {
        onLog?.call(
          'Error publishing batch ${i + 1}/${chunks.length}: $e',
          isError: true,
        );
      }
    }
  }

  /// Publishes single BLE device presence status to AWS IoT Core.
  Future<void> publishDeviceStatus({required bool online, String? targetDeviceId}) async {
    final effectiveDeviceId = targetDeviceId ?? deviceId;

    if (!isConnected || _client == null) {
      onLog?.call(
        'Device presence status ($effectiveDeviceId -> ${online ? "online" : "offline"}) ignored: MQTT client not connected (state: ${_client?.connectionStatus?.state}).',
        isError: false,
      );
      return;
    }

    try {
      final topic = MqttTopics.deviceStatus(effectiveDeviceId);
      _publishJson(topic, {
        'device_id': effectiveDeviceId,
        'state': online ? 'online' : 'offline',
        'gateway': 'mobile',
        'timestamp': DateTime.now().toUtc().toIso8601String(),
      });
      onLog?.call(
        'Device presence status ($effectiveDeviceId -> ${online ? "online" : "offline"}) published successfully to $topic',
        isError: false,
      );
    } catch (e) {
      onLog?.call(
        'Error publishing device presence ($effectiveDeviceId): $e',
        isError: false,
      );
    }
  }

  /// Publishes online status of gateway / device (alias).
  Future<void> publishGatewayStatus({required bool online}) =>
      publishDeviceStatus(online: online);

  /// Publishes gateway status on the user topic: `healthkicks/v1/users/{uid}/gateway-status`.
  Future<void> publishUserGatewayStatus({
    required bool online,
    String? targetUserId,
  }) async {
    final uid = targetUserId ?? effectiveUserId;

    if (!isConnected || _client == null || uid == null || uid.isEmpty) {
      return;
    }

    try {
      final topic = MqttTopics.userGatewayStatus(uid);
      _publishJson(topic, {
        'user_uuid': uid,
        'user_id': uid,
        'state': online ? 'online' : 'offline',
        'gateway': 'mobile',
        'timestamp': DateTime.now().toUtc().toIso8601String(),
      });
      onLog?.call(
        'User gateway status ($uid -> ${online ? "online" : "offline"}) published to $topic',
        isError: false,
      );
    } catch (e) {
      onLog?.call('Error publishing user gateway status: $e', isError: false);
    }
  }

  void disconnect() {
    _isDisposed = true;
    _reconnectScheduler.dispose();
    publishGatewayStatus(online: false);
    publishUserGatewayStatus(online: false);
    _updatesSub?.cancel();
    _updatesSub = null;
    if (_client != null) {
      try {
        _client!.onDisconnected = null;
        _client!.onAutoReconnect = null;
        _client!.onAutoReconnected = null;
        _client!.disconnect();
      } catch (_) {}
      _client = null;
    }
    _isConnected = false;
    _isConnecting = false;
    _messageRouter.dispose();
  }
}
