import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthkicks_mobile/controllers/fall_alert_countdown_timer.dart';
import 'package:healthkicks_mobile/controllers/fall_alert_location_tracker.dart';
import 'package:healthkicks_mobile/models/fall_alert_model.dart';
import 'package:healthkicks_mobile/services/location/fall_location_provider.dart';

class _ScriptedLocationProvider implements FallLocationProvider {
  final List<Future<FallAlertLocation?> Function()> _responses;
  int callCount = 0;

  _ScriptedLocationProvider(this._responses);

  @override
  Future<FallAlertLocation?> getCurrentLocation({
    Duration timeout = const Duration(seconds: 3),
  }) {
    final idx = callCount < _responses.length ? callCount : _responses.length - 1;
    callCount++;
    return _responses[idx]();
  }
}

void main() {
  group('FallAlertCountdownTimer', () {
    test('ticks down each interval and invokes onExpired at zero', () async {
      final timer = FallAlertCountdownTimer(
        tickInterval: const Duration(milliseconds: 15),
      );
      final ticks = <int>[];
      final expired = Completer<void>();

      timer.start(
        initialSeconds: 3,
        shouldContinue: () => true,
        onTick: ticks.add,
        onExpired: () {
          if (!expired.isCompleted) expired.complete();
        },
      );

      expect(timer.isActive, isTrue);
      await expired.future.timeout(const Duration(seconds: 2));

      expect(ticks, equals([2, 1]));
      expect(timer.remainingSeconds, equals(0));
      expect(timer.isActive, isFalse);
      timer.dispose();
    });

    test('cancel stops ticking before expiration', () async {
      final timer = FallAlertCountdownTimer(
        tickInterval: const Duration(milliseconds: 15),
      );
      var expiredCalled = false;

      timer.start(
        initialSeconds: 5,
        shouldContinue: () => true,
        onTick: (_) {},
        onExpired: () => expiredCalled = true,
      );

      timer.cancel();
      expect(timer.isActive, isFalse);

      await Future<void>.delayed(const Duration(milliseconds: 80));
      expect(expiredCalled, isFalse);
      timer.dispose();
    });

    test('syncRemaining updates the countdown mid-flight', () async {
      final timer = FallAlertCountdownTimer(
        tickInterval: const Duration(milliseconds: 15),
      );
      final expired = Completer<void>();

      timer.start(
        initialSeconds: 60,
        shouldContinue: () => true,
        onTick: (_) {},
        onExpired: () {
          if (!expired.isCompleted) expired.complete();
        },
      );

      timer.syncRemaining(1);
      await expired.future.timeout(const Duration(seconds: 1));
      expect(timer.remainingSeconds, equals(0));
      timer.dispose();
    });
  });

  group('FallAlertLocationTracker', () {
    test('resolveOnce returns null when provider exceeds timeout', () async {
      final provider = _ScriptedLocationProvider([
        () => Completer<FallAlertLocation?>().future,
      ]);
      final tracker = FallAlertLocationTracker(locationProvider: provider);

      final result = await tracker.resolveOnce(
        timeout: const Duration(milliseconds: 20),
      );
      expect(result, isNull);
      tracker.dispose();
    });

    test('startRetryLoop retries until a location fix arrives', () async {
      const expectedFix = FallAlertLocation(
        lat: 50.8503,
        lon: 4.3517,
        accuracyM: 8.0,
        capturedAt: 1730000000000,
      );
      final provider = _ScriptedLocationProvider([
        () async => null,
        () async => expectedFix,
      ]);
      final tracker = FallAlertLocationTracker(
        locationProvider: provider,
        retryInterval: const Duration(milliseconds: 15),
      );

      final resolved = Completer<FallAlertLocation>();
      tracker.startRetryLoop(
        eventId: 'evt-1',
        isStillPending: () => true,
        onLocationResolved: (loc) {
          if (!resolved.isCompleted) resolved.complete(loc);
        },
      );

      final fix = await resolved.future.timeout(const Duration(seconds: 2));
      expect(fix.lat, equals(50.8503));
      expect(fix.lon, equals(4.3517));
      expect(provider.callCount, equals(2));
      tracker.dispose();
    });

    test('cancel interrupts pending retry delay cleanly', () async {
      final provider = _ScriptedLocationProvider([
        () async => null,
      ]);
      final tracker = FallAlertLocationTracker(
        locationProvider: provider,
        retryInterval: const Duration(seconds: 10),
      );

      var resolvedCount = 0;
      tracker.startRetryLoop(
        eventId: 'evt-2',
        isStillPending: () => true,
        onLocationResolved: (_) => resolvedCount++,
      );

      await Future<void>.delayed(const Duration(milliseconds: 20));
      tracker.cancel();
      expect(resolvedCount, equals(0));
      tracker.dispose();
    });
  });
}
