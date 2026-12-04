import 'dart:async';
import 'dart:convert';

import '../../models/fall_alert_model.dart';
import '../../models/haptic_command_model.dart';
import '../../models/studio_command_model.dart';
import 'mqtt_identity_resolver.dart';

typedef MqttRouterLogCallback = void Function(String message, {bool isError});

/// Decodes incoming MQTT payloads by topic and dispatches them to typed broadcast streams.
class MqttMessageRouter {
  final _hapticCommandsController = StreamController<HapticCommandModel>.broadcast();
  final _studioCommandsController = StreamController<StudioCommandModel>.broadcast();
  final _fallAlertStatusController = StreamController<FallAlertStatusModel>.broadcast();

  Stream<HapticCommandModel> get hapticCommandStream => _hapticCommandsController.stream;
  Stream<StudioCommandModel> get studioCommandStream => _studioCommandsController.stream;
  Stream<FallAlertStatusModel> get fallAlertStatusStream => _fallAlertStatusController.stream;

  /// Dispatches an incoming [payloadStr] received on [topic] to the appropriate stream.
  void dispatch({
    required String topic,
    required String payloadStr,
    required String deviceId,
    required String? userId,
    MqttRouterLogCallback? onLog,
  }) {
    final hapticTopic = MqttTopics.hapticCommands(deviceId);
    final studioStartTopic = MqttTopics.studioStartCommands(deviceId);
    final fallStatusTopic =
        (userId != null && userId.isNotEmpty) ? MqttTopics.fallAlertStatus(userId) : null;

    if (topic == hapticTopic) {
      _dispatchHapticCommand(payloadStr, onLog);
    } else if (topic == studioStartTopic || topic.endsWith('/commands/studio/start')) {
      _dispatchStudioCommand(payloadStr, onLog);
    } else if ((fallStatusTopic != null && topic == fallStatusTopic) ||
        topic.endsWith('/fall-alert/status')) {
      _dispatchFallAlertStatus(payloadStr, onLog);
    }
  }

  void _dispatchHapticCommand(String payloadStr, MqttRouterLogCallback? onLog) {
    try {
      final jsonMap = jsonDecode(payloadStr) as Map<String, dynamic>;
      final command = HapticCommandModel.fromJson(jsonMap);
      if (!_hapticCommandsController.isClosed) {
        _hapticCommandsController.add(command);
      }
    } catch (e) {
      onLog?.call('Error decoding haptic command: $e', isError: true);
    }
  }

  void _dispatchStudioCommand(String payloadStr, MqttRouterLogCallback? onLog) {
    try {
      final jsonMap = jsonDecode(payloadStr) as Map<String, dynamic>;
      final command = StudioCommandModel.fromJson(jsonMap);
      onLog?.call(
        'Remote Studio command received (session: ${command.sessionId}, label: ${command.label}, duration: ${command.durationSec}s)',
        isError: false,
      );
      if (!_studioCommandsController.isClosed) {
        _studioCommandsController.add(command);
      }
    } catch (e) {
      onLog?.call('Error decoding remote Studio command: $e', isError: true);
    }
  }

  void _dispatchFallAlertStatus(String payloadStr, MqttRouterLogCallback? onLog) {
    try {
      final jsonMap = jsonDecode(payloadStr) as Map<String, dynamic>;
      final statusModel = FallAlertStatusModel.fromJson(jsonMap);
      onLog?.call(
        'Fall alert status received (event: ${statusModel.eventId}, state: ${statusModel.state})',
        isError: false,
      );
      if (!_fallAlertStatusController.isClosed) {
        _fallAlertStatusController.add(statusModel);
      }
    } catch (e) {
      onLog?.call('Error decoding fall alert status: $e', isError: true);
    }
  }

  void dispose() {
    _hapticCommandsController.close();
    _studioCommandsController.close();
    _fallAlertStatusController.close();
  }
}
