import 'dart:async';
import 'dart:math';

import '../../core/config/network_config.dart';

typedef TimerFactory = Timer Function(Duration duration, void Function() callback);

/// Manages capped exponential-backoff MQTT reconnection timers.
class MqttReconnectScheduler {
  final int maxDelaySeconds;
  final TimerFactory _timerFactory;

  Timer? _timer;
  int _attempts = 0;
  bool _isDisposed = false;

  MqttReconnectScheduler({
    this.maxDelaySeconds = NetworkConfig.mqttMaxReconnectDelaySeconds,
    TimerFactory? timerFactory,
  }) : _timerFactory = timerFactory ?? Timer.new;

  int get attempts => _attempts;
  bool get hasPendingTimer => _timer?.isActive ?? false;

  /// Computes the backoff delay in seconds for the given 1-based [attempt].
  int computeDelaySeconds(int attempt) =>
      min(pow(2, attempt).toInt(), maxDelaySeconds);

  /// Schedules the next reconnection attempt using exponential backoff.
  /// Returns the scheduled delay in seconds, or null if disposed.
  int? schedule({
    required void Function() onAttempt,
    void Function(int delaySeconds, int attempt)? onScheduled,
  }) {
    if (_isDisposed) return null;
    cancel();

    _attempts++;
    final delaySec = computeDelaySeconds(_attempts);
    onScheduled?.call(delaySec, _attempts);

    _timer = _timerFactory(Duration(seconds: delaySec), () {
      if (_isDisposed) return;
      onAttempt();
    });
    return delaySec;
  }

  /// Resets the retry counter after a successful connection.
  void reset() {
    _attempts = 0;
    cancel();
  }

  /// Cancels any pending reconnect timer without disposing the scheduler.
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  /// Permanently cancels pending timers and prevents future scheduling.
  void dispose() {
    _isDisposed = true;
    cancel();
  }
}
