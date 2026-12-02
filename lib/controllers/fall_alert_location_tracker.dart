import 'dart:async';
import 'package:flutter/foundation.dart';

import '../models/fall_alert_model.dart';
import '../services/location/fall_location_provider.dart';

/// Asynchronous GPS resolution and retry-loop tracker for active fall alerts.
///
/// Handles bounded one-shot fixes and background retries while an alert remains
/// in `PENDING`, ensuring all pending delay timers and completers are cancelled
/// cleanly when the alert transitions or the controller is disposed.
class FallAlertLocationTracker {
  final FallLocationProvider locationProvider;
  final Duration retryInterval;

  Timer? _retryDelayTimer;
  Completer<void>? _retryDelayCompleter;
  Future<void>? _activeLoopFuture;
  String? _activeEventId;
  bool _isDisposed = false;

  FallAlertLocationTracker({
    required this.locationProvider,
    this.retryInterval = const Duration(seconds: 2),
  });

  /// Attempts a single bounded GPS lookup, returning `null` on timeout.
  Future<FallAlertLocation?> resolveOnce({
    Duration timeout = const Duration(seconds: 3),
  }) async {
    try {
      return await locationProvider
          .getCurrentLocation(timeout: timeout)
          .timeout(timeout);
    } on TimeoutException {
      return null;
    }
  }

  /// Starts a background polling loop for [eventId] until a GPS fix is obtained
  /// or [isStillPending] returns `false`.
  void startRetryLoop({
    required String eventId,
    required bool Function() isStillPending,
    required ValueChanged<FallAlertLocation> onLocationResolved,
  }) {
    if (_isDisposed) return;
    if (_activeEventId == eventId && _activeLoopFuture != null) {
      return;
    }
    _activeEventId = eventId;
    _activeLoopFuture = _runLoop(
      eventId: eventId,
      isStillPending: isStillPending,
      onLocationResolved: onLocationResolved,
    );
    unawaited(_activeLoopFuture);
  }

  Future<void> _runLoop({
    required String eventId,
    required bool Function() isStillPending,
    required ValueChanged<FallAlertLocation> onLocationResolved,
  }) async {
    try {
      while (!_isDisposed && _activeEventId == eventId && isStillPending()) {
        final location = await resolveOnce(timeout: const Duration(seconds: 3));
        if (_isDisposed || _activeEventId != eventId || !isStillPending()) {
          return;
        }
        if (location != null) {
          onLocationResolved(location);
          return;
        }
        await _waitForNextAttempt();
      }
    } finally {
      if (_activeEventId == eventId) {
        _activeLoopFuture = null;
      }
    }
  }

  Future<void> _waitForNextAttempt() {
    final completer = Completer<void>();
    _retryDelayCompleter = completer;
    _retryDelayTimer = Timer(retryInterval, () {
      _retryDelayTimer = null;
      _retryDelayCompleter = null;
      if (!completer.isCompleted) completer.complete();
    });
    return completer.future;
  }

  /// Cancels any pending retry delay and stops the active retry loop.
  void cancel() {
    _activeEventId = null;
    _retryDelayTimer?.cancel();
    _retryDelayTimer = null;
    final completer = _retryDelayCompleter;
    _retryDelayCompleter = null;
    if (completer != null && !completer.isCompleted) {
      completer.complete();
    }
  }

  /// Permanently stops any active retries and marks this tracker as disposed.
  void dispose() {
    _isDisposed = true;
    cancel();
  }
}
