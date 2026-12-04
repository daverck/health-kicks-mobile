import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../../core/localization/app_localizations.dart';
import '../../services/audio/studio_audio_feedback_service.dart';

enum CalibrationStep { idle, calibrating, success, error }

/// Interactive modal dialog executing the 4.0s tilt calibration protocol.
class ImuCalibrationDialog extends StatefulWidget {
  final Future<void> Function()? onCalibrate;
  final bool isConnected;
  final Stream<String>? studioStatusStream;
  final StudioAudioFeedbackService? audioService;

  const ImuCalibrationDialog({
    super.key,
    required this.onCalibrate,
    required this.isConnected,
    this.studioStatusStream,
    this.audioService,
  });

  @override
  State<ImuCalibrationDialog> createState() => _ImuCalibrationDialogState();
}

class _ImuCalibrationDialogState extends State<ImuCalibrationDialog> {
  CalibrationStep _step = CalibrationStep.idle;
  double _remainingSeconds = 4.0;
  Timer? _countdownTimer;
  StreamSubscription<String>? _statusSubscription;
  String _errorMessage = '';

  late final StudioAudioFeedbackService _audioService;
  bool _ownsAudioService = false;

  @override
  void initState() {
    super.initState();
    if (widget.audioService != null) {
      _audioService = widget.audioService!;
    } else {
      _audioService = StudioAudioFeedbackService();
      _ownsAudioService = true;
    }

    if (widget.studioStatusStream != null) {
      _statusSubscription = widget.studioStatusStream!.listen((status) {
        if (!mounted) return;
        if (status.contains('CALIBRATION_OK')) {
          _onCalibrationSuccess();
        } else if (status.contains('CALIBRATION_ERROR')) {
          _onCalibrationError(appLocalizationsOf(context).calibrationShoeError);
        }
      });
    }
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _statusSubscription?.cancel();
    _audioService.stopContinuousTone();
    if (_ownsAudioService) {
      _audioService.dispose();
    }
    super.dispose();
  }

  void _onCalibrationSuccess() {
    _countdownTimer?.cancel();
    _audioService.playFinishedChime();
    if (mounted) {
      setState(() {
        _step = CalibrationStep.success;
      });
    }
  }

  void _onCalibrationError(String msg) {
    _countdownTimer?.cancel();
    _audioService.stopContinuousTone();
    if (mounted) {
      setState(() {
        _step = CalibrationStep.error;
        _errorMessage = msg;
      });
    }
  }

  Future<void> _startCalibration() async {
    final l10n = appLocalizationsOf(context);
    setState(() {
      _step = CalibrationStep.calibrating;
      _remainingSeconds = 4.0;
      _errorMessage = '';
    });
    _audioService.startContinuousRecordingTone();

    try {
      if (widget.onCalibrate != null) {
        await widget.onCalibrate!();
      }
    } catch (e) {
      _onCalibrationError(l10n.calibrationCommandFailed(e.toString()));
      return;
    }

    const intervalMs = 100;
    _countdownTimer = Timer.periodic(const Duration(milliseconds: intervalMs), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _remainingSeconds -= intervalMs / 1000.0;
        if (_remainingSeconds <= 0.0) {
          _remainingSeconds = 0.0;
          timer.cancel();
          if (_step == CalibrationStep.calibrating) {
            _onCalibrationSuccess();
          }
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = appLocalizationsOf(context);

    return AlertDialog(
      title: Row(
        children: [
          Icon(Icons.screen_rotation_outlined, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(child: Text(l10n.calibrationDialogTitle, style: const TextStyle(fontSize: 18))),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!widget.isConnected) ...[
              Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(color: Colors.amber.shade700),
                ),
                child: Row(
                  children: [
                    Icon(Icons.bluetooth_disabled, color: Colors.amber.shade800),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.calibrationBleDisconnectedWarning,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],

            if (_step == CalibrationStep.idle) ...[
              Text(
                l10n.calibrationInstructions,
                style: const TextStyle(fontSize: 13, height: 1.4),
              ),
            ] else if (_step == CalibrationStep.calibrating) ...[
              Text(
                l10n.calibrationMeasuring,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              LinearProgressIndicator(
                value: (4.0 - _remainingSeconds) / 4.0,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                color: theme.colorScheme.primary,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.calibrationRemainingSeconds(_remainingSeconds.toStringAsFixed(1)),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
            ] else if (_step == CalibrationStep.success) ...[
              Container(
                padding: const EdgeInsets.all(14.0),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(color: Colors.green.shade600),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.calibrationSuccessMessage,
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ] else if (_step == CalibrationStep.error) ...[
              Container(
                padding: const EdgeInsets.all(14.0),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(color: Colors.red.shade600),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _errorMessage.isNotEmpty ? _errorMessage : l10n.calibrationFailedFallback,
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        if (_step == CalibrationStep.idle) ...[
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton.icon(
            icon: const Icon(Icons.play_arrow, size: 18),
            label: Text(l10n.calibrationStartButton),
            onPressed: widget.isConnected ? _startCalibration : null,
          ),
        ] else if (_step == CalibrationStep.calibrating) ...[
          TextButton(
            onPressed: () {
              _countdownTimer?.cancel();
              _audioService.stopContinuousTone();
              Navigator.of(context).pop();
            },
            child: Text(l10n.cancel),
          ),
        ] else if (_step == CalibrationStep.success) ...[
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.calibrationFinishButton),
          ),
        ] else if (_step == CalibrationStep.error) ...[
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.close),
          ),
          FilledButton(
            onPressed: widget.isConnected ? _startCalibration : null,
            child: Text(l10n.retry),
          ),
        ],
      ],
    );
  }
}
