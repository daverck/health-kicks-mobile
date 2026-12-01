// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'HealthKicks Mobile';

  @override
  String get loading => 'Loading…';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get retry => 'Retry';

  @override
  String get refresh => 'Refresh';

  @override
  String get confirm => 'Confirm';

  @override
  String get viewAll => 'View all';

  @override
  String get connected => 'Connected';

  @override
  String get disconnected => 'Disconnected';

  @override
  String get status => 'Status';

  @override
  String get details => 'Details';

  @override
  String get error => 'Error';

  @override
  String get success => 'Success';

  @override
  String get active => 'Active';

  @override
  String get inactive => 'Inactive';

  @override
  String get loginTitle => 'Sign In';

  @override
  String get loginSubtitle => 'Access your HealthKicks space';

  @override
  String get emailLabel => 'Email address';

  @override
  String get passwordLabel => 'Password';

  @override
  String get loginButton => 'Sign In';

  @override
  String get logout => 'Log Out';

  @override
  String get dangerZone => 'DANGER ZONE';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountConfirmTitle => 'Delete your account?';

  @override
  String get deleteAccountConfirmMessage =>
      'This action is irreversible. Your profile data, step history, fall alerts, and emergency contacts will be permanently deleted. Already anonymized sensor data will be dissociated from your identity.';

  @override
  String get deleteAccountConfirmButton => 'Delete permanently';

  @override
  String get deleteAccountSuccess => 'Your account was successfully deleted.';

  @override
  String get deleteAccountError => 'Failed to delete account.';

  @override
  String get sessionChecking => 'Checking session...';

  @override
  String get invalidCredentials => 'Invalid email or password.';

  @override
  String get dashboardTitle => 'Gateway Dashboard';

  @override
  String get bluetoothCardTitle => 'Bluetooth Low Energy';

  @override
  String get cloudCardTitle => 'AWS IoT Core Cloud';

  @override
  String get testHaptic => 'Haptic Test';

  @override
  String get testHapticDesc => 'Trigger a vibrotactile pulse';

  @override
  String get studioSessionButton => 'Studio Session';

  @override
  String get hapticSuccess => 'Vibration sent successfully';

  @override
  String get stepsToday => 'Steps today';

  @override
  String stepsGoal(int goal) {
    return 'Goal: $goal steps';
  }

  @override
  String get cadence => 'Cadence';

  @override
  String get spmUnit => 'SPM';

  @override
  String get stepsHistory => 'Pedometer History';

  @override
  String get syncSteps => 'Sync steps';

  @override
  String get stepsSyncSuccess => 'Steps synchronized successfully';

  @override
  String get recentActivities => 'Recent activities';

  @override
  String get waitingDetections => 'Waiting for detections...';

  @override
  String get fallBadge => 'FALL';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get bluetoothAndCloud => 'BLUETOOTH & CLOUD';

  @override
  String get bluetoothFootwear => 'Connected footwear (BLE)';

  @override
  String get cloudIot => 'Cloud Gateway (AWS IoT)';

  @override
  String get scanBle => 'Scan';

  @override
  String get disconnectBle => 'Disconnect';

  @override
  String get reconnectMqtt => 'Reconnect Cloud';

  @override
  String get inactivitySection => 'PROLONGED INACTIVITY REMINDER';

  @override
  String get inactivityTitle => 'Prolonged inactivity reminder';

  @override
  String get inactivityDesc =>
      'Discreetly vibrates the shoe after a long period of sitting without walking';

  @override
  String inactivityThreshold(int minutes) {
    return 'Duration before alert: $minutes minutes';
  }

  @override
  String inactivityCooldown(int minutes) {
    return 'Repeat delay: $minutes minutes';
  }

  @override
  String get sensorCalibrationSection => 'SENSOR CALIBRATION';

  @override
  String get sensorCalibrationTitle => 'Tilt Calibration';

  @override
  String get sensorCalibrationDesc =>
      'Recalibrate IMU sensor for optimal step counting and orientation';

  @override
  String get calibrateAction => 'Calibrate';

  @override
  String get appearanceTheme => 'APPEARANCE & THEME';

  @override
  String get themeTitle => 'Application theme';

  @override
  String get themeDesc => 'Choose light, dark, or automatic system theme.';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageRegion => 'LANGUAGE & REGION';

  @override
  String get languageTitle => 'Application language';

  @override
  String get languageDesc => 'Select your preferred display language.';

  @override
  String get systemInfo => 'SYSTEM INFORMATION';

  @override
  String get firmwareUpdate => 'Firmware update (OTA)';

  @override
  String get eventLogsTitle => 'Event Logs';

  @override
  String get clearLogs => 'Clear logs';

  @override
  String get exportLogs => 'Export by email';

  @override
  String get studioTitle => 'Studio Recording Session';

  @override
  String get studioSubtitle => 'High-frequency 54 Hz biomechanical capture';

  @override
  String get studioActivityType => 'Activity type';

  @override
  String get studioStartRecording => 'Start recording';

  @override
  String studioCountdown(int step) {
    return 'Get ready: $step/3';
  }

  @override
  String get studioRecording => 'Recording in progress...';

  @override
  String get studioTransmitting => 'Syncing biomechanical telemetry...';

  @override
  String get studioSuccess => 'Capture completed successfully!';

  @override
  String get customActivityLabel => 'Other / Custom';

  @override
  String get evtFallForward => 'Forward fall';

  @override
  String get evtFallBackward => 'Backward fall';

  @override
  String get evtFallLateral => 'Lateral fall';

  @override
  String get evtFallRecovery => 'Recovered fall';

  @override
  String get evtStandUp => 'Standing up';

  @override
  String get evtFallGeneric => 'Fall';

  @override
  String get evtFallDetected => 'Fall detected';

  @override
  String get evtFreeFall => 'Free fall (high impact)';

  @override
  String get evtHighImpact => 'High impact';

  @override
  String get evtStumbleRecover => 'Stumble recovered';

  @override
  String get evtProlongedImmobility => 'Prolonged immobility';

  @override
  String get evtInactivityAlert => 'Inactivity reminder';

  @override
  String get evtWalk => 'Walking';

  @override
  String get evtRun => 'Running';

  @override
  String get evtStairs => 'Stairs';

  @override
  String get evtStairsUp => 'Stairs (Ascent)';

  @override
  String get evtStairsDown => 'Stairs (Descent)';

  @override
  String get evtCalibration => 'Sensor calibration';

  @override
  String get evtIdle => 'Idle';

  @override
  String get evtSitDown => 'Seated';

  @override
  String get evtLyingSupine => 'Lying supine';

  @override
  String get evtLyingProne => 'Lying prone';

  @override
  String get evtLyingLateral => 'Lying lateral';

  @override
  String get evtLieDown => 'Lie down (Transition)';

  @override
  String get evtJump => 'Jump';

  @override
  String get evtActivityTransition => 'Activity transition';

  @override
  String get studioGaugePrepare => 'Get ready: 3... 2... 1...';

  @override
  String get studioGaugeVibrateHint => 'The shoe vibrates to pace the start.';

  @override
  String get studioGaugeRecording => '🔴 Recording in progress...';

  @override
  String get studioGaugePerformGesture =>
      'Perform the requested gesture until the bar completes.';

  @override
  String get studioGaugeSyncing => '⚡ Synchronizing biomechanical data...';

  @override
  String studioGaugeTransferringFrames(int count) {
    return 'Transferring $count high-frequency frames...';
  }

  @override
  String get studioGaugeReceivingFrames =>
      'Receiving high-frequency frames via BLE...';

  @override
  String get studioGaugeSuccess => '✅ Capture completed successfully!';

  @override
  String studioGaugeSamplesSynced(int count) {
    return '$count samples synchronized.';
  }

  @override
  String get studioGaugeCancelled => 'Session cancelled';

  @override
  String get studioGaugeErrorTitle => 'Studio Error';

  @override
  String get studioGaugeErrorFallback => 'An error occurred during capture.';
}
