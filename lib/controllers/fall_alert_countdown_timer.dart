import 'dart:async';
import 'package:flutter/foundation.dart';

/// Periodic 1-second countdown timer used during the fall-alert `PENDING` window.
///
/// Decouples timer lifecycle and expiry handling from [FallAlertController] so
/// countdown transitions can be tested independently.
class FallAlertCountdownTimer {
  final Duration tickInterval;

  Timer? _timer;
  int _remainingSeconds = 0;
  bool _isDisposed = false;

  FallAlertCountdownTimer({
    this.tickInterval = const Duration(seconds: 1),
  });

  /// Whether the countdown timer is currently running.
  bool get isActive => _timer?.isActive ?? false;

  /// Current remaining seconds tracked by the timer.
  int get remainingSeconds => _remainingSeconds;

  /// Starts (or restarts) the periodic countdown from [initialSeconds].
  void start({
    required int initialSeconds,
    required bool Function() shouldContinue,
    required ValueChanged<int> onTick,
    required VoidCallback onExpired,
  }) {
    if (_isDisposed) return;
    _timer?.cancel();
    _remainingSeconds = initialSeconds;

    _timer = Timer.periodic(tickInterval, (timer) {
      if (_isDisposed || !shouldContinue()) {
        timer.cancel();
        return;
      }
      if (_remainingSeconds > 1) {
        _remainingSeconds--;
        onTick(_remainingSeconds);
      } else {
        _remainingSeconds = 0;
        timer.cancel();
        onExpired();
      }
    });
  }

  /// Aligns the remaining seconds with an authoritative backend `nextActionAt`.
  void syncRemaining(int seconds) {
    _remainingSeconds = seconds;
  }

  /// Cancels any active countdown timer without disposing this instance.
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  /// Permanently cancels the timer and marks this helper as disposed.
  void dispose() {
    _isDisposed = true;
    cancel();
  }
}
