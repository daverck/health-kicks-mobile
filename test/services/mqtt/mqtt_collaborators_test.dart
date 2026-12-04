import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:healthkicks_mobile/services/auth/auth_service.dart';
import 'package:healthkicks_mobile/services/auth/iot_credentials_model.dart';
import 'package:healthkicks_mobile/services/auth/iot_credentials_repository.dart';
import 'package:healthkicks_mobile/services/auth/token_storage_service.dart';
import 'package:healthkicks_mobile/services/mqtt/mqtt_identity_resolver.dart';
import 'package:healthkicks_mobile/services/mqtt/mqtt_message_router.dart';
import 'package:healthkicks_mobile/services/mqtt/mqtt_reconnect_scheduler.dart';

class _StubCredentialsRepo implements IotCredentialsRepository {
  @override
  TokenStorageService? get tokenStorage => null;
  @override
  AuthService? get authService => null;
  @override
  IoTCredentials? get currentCredentials => null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeTimer implements Timer {
  final Duration duration;
  final void Function() callback;
  bool cancelled = false;

  _FakeTimer(this.duration, this.callback);

  @override
  void cancel() => cancelled = true;

  @override
  bool get isActive => !cancelled;

  @override
  int get tick => 0;

  void fire() {
    if (!cancelled) callback();
  }
}

IoTCredentials _makeCreds({String? userUuid}) => IoTCredentials(
      accessKeyId: 'AKIAEXAMPLE',
      secretAccessKey: 'SECRETEXAMPLE',
      sessionToken: 'TOKENEXAMPLE',
      expiration: DateTime.now().toUtc().add(const Duration(hours: 1)),
      iotEndpoint: 'example-ats.iot.eu-west-1.amazonaws.com',
      region: 'eu-west-1',
      userUuid: userUuid,
    );

void main() {
  group('MqttTopics', () {
    test('builds contract-compliant device and user topics', () {
      expect(MqttTopics.hapticCommands('HK-2'), 'healthkicks/v1/HK-2/commands/haptic');
      expect(
        MqttTopics.studioStartCommands('HK-2'),
        'healthkicks/v1/HK-2/commands/studio/start',
      );
      expect(
        MqttTopics.fallAlertStatus('u-1'),
        'healthkicks/v1/users/u-1/fall-alert/status',
      );
      expect(
        MqttTopics.fallAlertEvents('u-1'),
        'healthkicks/v1/users/u-1/events/fall-alert',
      );
      expect(
        MqttTopics.activityDetections('HK-2'),
        'healthkicks/v1/HK-2/events/detection',
      );
      expect(MqttTopics.rawTelemetry('HK-2'), 'healthkicks/v1/HK-2/telemetry/raw');
      expect(MqttTopics.deviceStatus('HK-2'), 'healthkicks/v1/HK-2/status');
      expect(
        MqttTopics.userGatewayStatus('u-1'),
        'healthkicks/v1/users/u-1/gateway-status',
      );
    });
  });

  group('MqttIdentityResolver', () {
    const uuidA = '11111111-2222-3333-4444-555555555555';
    const uuidB = 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee';
    final resolver = MqttIdentityResolver();

    test('prioritizes AuthUser UUID over STS credentials and configured userId', () async {
      final repo = _StubCredentialsRepo();
      final user = AuthUser(
        uuid: uuidA,
        pseudonym: 'SUBJ-1',
        email: 'a@example.com',
        role: 'user',
      );

      final resolved = await resolver.resolveConnectUserId(
        credentials: _makeCreds(userUuid: uuidB),
        configuredUserId: '42',
        authUserProvider: () => user,
        credentialsRepository: repo,
      );

      expect(resolved, uuidA);
    });

    test('falls back to STS userUuid when AuthUser is absent', () async {
      final repo = _StubCredentialsRepo();
      final resolved = await resolver.resolveConnectUserId(
        credentials: _makeCreds(userUuid: uuidB),
        configuredUserId: '42',
        credentialsRepository: repo,
      );

      expect(resolved, uuidB);
    });

    test('rejects unknown or empty userId to preserve multi-tenant isolation', () async {
      final repo = _StubCredentialsRepo();
      final resolved = await resolver.resolveConnectUserId(
        credentials: _makeCreds(),
        configuredUserId: 'unknown',
        credentialsRepository: repo,
      );

      expect(resolved, isNull);
    });

    test('preserves matching clientId and regenerates mismatched clientId', () {
      expect(
        resolver.resolveEffectiveClientId(
          configuredClientId: 'healthkicks-mobile-$uuidA-12345678',
          resolvedUserId: uuidA,
        ),
        'healthkicks-mobile-$uuidA-12345678',
      );

      final regenerated = resolver.resolveEffectiveClientId(
        configuredClientId: 'healthkicks-mobile-other-12345678',
        resolvedUserId: uuidA,
      );
      expect(regenerated, startsWith('healthkicks-mobile-$uuidA-'));
      expect(regenerated.length, 'healthkicks-mobile-$uuidA-'.length + 8);
    });
  });

  group('MqttReconnectScheduler', () {
    test('schedules exponential backoff capped at 30s and resets cleanly', () {
      final createdTimers = <_FakeTimer>[];
      final scheduler = MqttReconnectScheduler(
        maxDelaySeconds: 30,
        timerFactory: (duration, cb) {
          final t = _FakeTimer(duration, cb);
          createdTimers.add(t);
          return t;
        },
      );

      final delays = <int>[];
      for (int i = 0; i < 6; i++) {
        delays.add(scheduler.schedule(onAttempt: () {})!);
      }
      expect(delays, [2, 4, 8, 16, 30, 30]);
      // Previous timers are cancelled when a new one is scheduled
      expect(createdTimers[0].cancelled, isTrue);
      expect(createdTimers.last.cancelled, isFalse);

      scheduler.reset();
      expect(scheduler.attempts, 0);
      expect(createdTimers.last.cancelled, isTrue);
      expect(scheduler.schedule(onAttempt: () {}), 2);
    });

    test('dispose prevents pending timer execution and future schedules', () {
      late _FakeTimer captured;
      var fired = false;
      final scheduler = MqttReconnectScheduler(
        timerFactory: (duration, cb) {
          captured = _FakeTimer(duration, cb);
          return captured;
        },
      );

      scheduler.schedule(onAttempt: () => fired = true);
      scheduler.dispose();

      captured.fire();
      expect(fired, isFalse);
      expect(scheduler.schedule(onAttempt: () {}), isNull);
    });
  });

  group('MqttMessageRouter', () {
    test('dispatches haptic, studio, and fall-alert-status messages to streams', () async {
      final router = MqttMessageRouter();
      addTearDown(router.dispose);

      final hapticFuture = router.hapticCommandStream.first;
      final studioFuture = router.studioCommandStream.first;
      final fallFuture = router.fallAlertStatusStream.first;

      router.dispatch(
        topic: MqttTopics.hapticCommands('HK-2'),
        payloadStr: jsonEncode({'pattern': 'double_pulse', 'intensity': 200, 'duration_ms': 300}),
        deviceId: 'HK-2',
        userId: 'u-1',
      );
      router.dispatch(
        topic: MqttTopics.studioStartCommands('HK-2'),
        payloadStr: jsonEncode({
          'session_id': 'sess-1',
          'label': 'walk',
          'duration_sec': 5,
        }),
        deviceId: 'HK-2',
        userId: 'u-1',
      );
      router.dispatch(
        topic: MqttTopics.fallAlertStatus('u-1'),
        payloadStr: jsonEncode({
          'event_id': 'evt-1',
          'state': 'ACKNOWLEDGED',
        }),
        deviceId: 'HK-2',
        userId: 'u-1',
      );

      final haptic = await hapticFuture;
      final studio = await studioFuture;
      final fall = await fallFuture;

      expect(haptic.intensity, 200);
      expect(studio.sessionId, 'sess-1');
      expect(fall.eventId, 'evt-1');
      expect(fall.state, 'ACKNOWLEDGED');
    });

    test('logs error without throwing on malformed JSON', () {
      final router = MqttMessageRouter();
      addTearDown(router.dispose);

      String? logged;
      var wasError = false;
      router.dispatch(
        topic: MqttTopics.hapticCommands('HK-2'),
        payloadStr: '{not valid json',
        deviceId: 'HK-2',
        userId: 'u-1',
        onLog: (msg, {bool isError = false}) {
          logged = msg;
          wasError = isError;
        },
      );

      expect(wasError, isTrue);
      expect(logged, contains('Error decoding haptic command'));
    });
  });
}
