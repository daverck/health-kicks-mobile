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

  @override
  String get fallAlertTitleAcknowledged => 'Assistance confirmed';

  @override
  String get fallAlertTitleExhausted => 'No contact responded — Call 112';

  @override
  String get fallAlertTitleEscalating =>
      'Alert sent to your emergency contacts';

  @override
  String get fallAlertTitlePending => 'Fall detected — Are you okay?';

  @override
  String get fallAlertSecondsUnit => 'seconds';

  @override
  String get fallAlertPendingDesc =>
      'If you do not respond, an alert will be sent to your emergency contacts.';

  @override
  String fallAlertEscalatingRankTotal(int rank, int total) {
    return 'Alert sent to contact #$rank of $total — Waiting for confirmation…';
  }

  @override
  String fallAlertEscalatingRankOnly(int rank) {
    return 'Alert sent to contact #$rank — Waiting for confirmation…';
  }

  @override
  String get fallAlertEscalatingGeneric =>
      'Alert transmitted — Waiting for confirmation…';

  @override
  String get fallAlertDefaultContactName => 'A contact';

  @override
  String fallAlertAcknowledgedBy(String name) {
    return 'Rest assured: $name has taken charge of your alert';
  }

  @override
  String get fallAlertExhaustedDesc =>
      'No contact was able to confirm assistance within the allotted time. Contact emergency services immediately.';

  @override
  String get fallAlertCloseScreen => 'Close screen';

  @override
  String get fallAlertImOkayCancel => 'I\'m okay (Cancel alert)';

  @override
  String get fallAlertNeedHelpNow => 'I need help now';

  @override
  String get fallAlertCall112 => 'Call 112';

  @override
  String get eventsHistoryTitle => 'Event History';

  @override
  String get eventsFilterAll => 'All';

  @override
  String get eventsFilterFalls => 'Falls / Emergencies';

  @override
  String get eventsFilterImpacts => 'Impacts';

  @override
  String get eventsFilterActivity => 'Activity';

  @override
  String get eventsEmptyTitle => 'No events detected';

  @override
  String get eventsEmptySubtitle =>
      'Biomechanical alerts and events recorded for this category will appear here.';

  @override
  String get eventsLoadErrorTitle => 'Loading error';

  @override
  String get eventsLoadErrorFallback => 'A network error occurred.';

  @override
  String get eventLogsEmptySnack => 'The event log is empty.';

  @override
  String get eventLogsClearDialogTitle => 'Clear logs';

  @override
  String get eventLogsClearDialogContent =>
      'Do you really want to clear all events from the local log?';

  @override
  String get eventLogsClearConfirm => 'Clear';

  @override
  String get eventLogsScreenTitle => 'Event Log';

  @override
  String get eventLogsExportTooltip => 'Export by email';

  @override
  String get eventLogsClearTooltip => 'Clear log';

  @override
  String get eventLogsSearchHint => 'Search logs...';

  @override
  String get eventLogsNoEvents => 'No events recorded.';

  @override
  String get eventLogsNoFilterMatch => 'No logs match the current filter.';

  @override
  String get eventLogsLineCopied => 'Log line copied!';

  @override
  String eventLogsTotalCount(int filtered, int total) {
    return 'Total: $filtered / $total events';
  }

  @override
  String get eventLogsScrollBottom => 'Bottom';

  @override
  String get stepsHistoryScreenTitle => 'Step History';

  @override
  String get stepsSyncingSnack => 'Synchronizing steps with server...';

  @override
  String get stepsSyncSuccessSnack => 'Synchronization successful!';

  @override
  String get stepsSyncPartialSnack => 'Partial or deferred synchronization.';

  @override
  String get stepsSyncNowTooltip => 'Sync now';

  @override
  String get stepsLast7Days => 'Last 7 days';

  @override
  String get stepsLast30Days => 'Last 30 days';

  @override
  String get stepsAveragePerDay => 'Daily avg';

  @override
  String get stepsBestDay => 'Best day';

  @override
  String get stepsTotalAccumulated => 'Cumulative total';

  @override
  String get stepsLegendWalk => 'Walk';

  @override
  String get stepsLegendRun => 'Run';

  @override
  String get stepsLegendStairs => 'Stairs';

  @override
  String get stepsLegendOther => 'Other';

  @override
  String get stepsDailyBreakdown => 'Daily breakdown';

  @override
  String stepsCountLabel(int count) {
    return '$count steps';
  }

  @override
  String stepsWalkCount(int count) {
    return 'Walk: $count';
  }

  @override
  String stepsRunCount(int count) {
    return 'Run: $count';
  }

  @override
  String stepsStairsCount(int count) {
    return 'Stairs: $count';
  }

  @override
  String stepsOtherCount(int count) {
    return 'Other: $count';
  }

  @override
  String gatewayBleConnectedTooltip(String device, int mtu) {
    return 'Bluetooth connected ($device, MTU: $mtu)';
  }

  @override
  String get gatewayBleScanningTooltip => 'Bluetooth: Scanning...';

  @override
  String get gatewayBleConnectingTooltip => 'Bluetooth: Connecting...';

  @override
  String get gatewayBleDisconnectedTooltip => 'Bluetooth disconnected';

  @override
  String gatewayMqttConnectedTooltip(String region) {
    return 'AWS IoT Core: Connected (Port 443 WSS, $region)';
  }

  @override
  String get gatewayMqttDisconnectedTooltip => 'AWS IoT Core: Disconnected';

  @override
  String gatewayShoeLabel(String deviceId) {
    return 'Shoe $deviceId';
  }

  @override
  String get loginPlatformTagline =>
      'Biomechanical analysis platform & IoT gateway';

  @override
  String get loginAuthenticating => 'Authenticating...';

  @override
  String get loginContinueWithGoogle => 'Continue with Google';

  @override
  String get loginContinueWithMicrosoft => 'Continue with Microsoft / Azure';

  @override
  String get settingsAccountSectionHeader => 'ACCOUNT & PROFILE';

  @override
  String get settingsDefaultUserName => 'User';

  @override
  String get settingsSystemInfoHeader => 'SYSTEM INFORMATION';

  @override
  String get settingsMobileAppTitle => 'Mobile application';

  @override
  String get settingsFirmwareTileTitle => 'Connected shoe firmware (ESP32-S3)';

  @override
  String get settingsGatewaySectionHeader => 'GATEWAY & CONNECTIVITY';

  @override
  String settingsBleConnectedMtu(int mtu) {
    return 'Connected (MTU: $mtu)';
  }

  @override
  String get settingsBleScanning => 'Scanning...';

  @override
  String get settingsBleConnecting => 'Connecting...';

  @override
  String settingsTargetDevice(String deviceName) {
    return 'Target device: $deviceName';
  }

  @override
  String get settingsRescanBle => 'Re-scan';

  @override
  String get settingsCalibrateShoeAttitude => 'Calibrate sensor attitude';

  @override
  String get settingsMqttGatewayDesc =>
      'WebSockets MQTT SigV4 Gateway (Port 443)';

  @override
  String get settingsReconnectCloudMqtt => 'Reconnect Cloud MQTT';

  @override
  String get settingsFallSensitivityTitle => 'Fall detection sensitivity';

  @override
  String get settingsFallSensitivitySubtitle =>
      'Adjust the confidence threshold to trigger alerts';

  @override
  String get settingsBleSyncedLive => 'Synced live with the shoe';

  @override
  String get settingsBleSyncOnNextConnect => 'Will sync on next BLE connection';

  @override
  String get settingsSedentaryAlertTitle => 'Sedentary alert';

  @override
  String get settingsSedentaryAlertSubtitle =>
      'Subtle shoe vibration after a long period of immobility';

  @override
  String get settingsDelayBeforeFirstAlert => 'Delay before first alert';

  @override
  String get settingsRepeatAlertsTitle => 'Repeat alerts';

  @override
  String get settingsRepeatAlertsSubtitle =>
      'Vibrates the shoe at regular intervals if you remain seated';

  @override
  String get settingsRepeatCooldownLabel => 'Repeat delay (Cooldown / Snooze)';

  @override
  String get settingsActiveSurveillanceTitle => 'Active Surveillance Mode';

  @override
  String get settingsActiveSurveillanceSubtitle =>
      'Keeps connection active with screen off for recording and telemetry';

  @override
  String get settingsActiveSurveillanceDisabledSnack =>
      'Active Surveillance Mode disabled.';

  @override
  String get settingsActiveSurveillanceAndroidOnly =>
      'Keeping the BLE/MQTT gateway active with the screen off is currently limited to Android. iOS is not supported for this mode due to OS background restrictions.';

  @override
  String get settingsBatterySmartTitle => 'Smart battery management';

  @override
  String get settingsBatterySmartDesc =>
      'A persistent notification stays visible while surveillance is active.\nIf the shoe is powered off or out of range for more than 5 minutes, the service stops automatically to save battery.';

  @override
  String get settingsFallDetectionHeader => 'FALL DETECTION';

  @override
  String get settingsInactivityHeader => 'PROLONGED INACTIVITY REMINDER';

  @override
  String get settingsCalibrationHeader => 'SENSOR CALIBRATION (ATTITUDE)';

  @override
  String get settingsCalibrationZeroTitle =>
      'Attitude calibration (Zero gravity)';

  @override
  String get settingsCalibrationZeroSubtitle =>
      'Recalibrates horizontality and mechanical tilt compensation';

  @override
  String get settingsHealthIntegrationsHeader =>
      'HEALTH INTEGRATIONS (CONNECTIVITY)';

  @override
  String get healthConnectSubtitleDefault =>
      'Export shoe steps to your health apps (Google Fit, etc.)';

  @override
  String healthConnectSubtitleSynced(String time) {
    return 'Active • Last sync: $time';
  }

  @override
  String get healthConnectDisabledSnack =>
      'Google Health Connect sync disabled.';

  @override
  String get healthConnectAndroidOnlySnack =>
      'Google Health Connect is only available on Android devices.';

  @override
  String get healthConnectEnabledSnack => 'Google Health Connect sync enabled!';

  @override
  String get healthConnectPermissionDeniedSnack => 'Permission denied by user.';

  @override
  String get healthConnectInstallTitle => 'Health Connect required';

  @override
  String get healthConnectInstallContent =>
      'Google Health Connect is not installed on this device.\n\nWould you like to open Google Play Store to install it and enable synchronization?';

  @override
  String get healthConnectInstallLater => 'Later';

  @override
  String get healthConnectInstallAction => 'Install';

  @override
  String get firmwareUpdateScreenTitle => 'OTA Firmware Update';

  @override
  String get firmwareUpToDateTitle => 'Firmware already up to date';

  @override
  String firmwareUpToDateMessage(String installed, String cloud) {
    return 'The version installed on the shoe ($installed) is already equal to or newer than the selected cloud release ($cloud).\n\nDo you want to force re-downloading and flashing this version?';
  }

  @override
  String get firmwareForceDownload => 'Force download';

  @override
  String firmwareDownloadSuccess(String sizeKb) {
    return 'Binary downloaded successfully ($sizeKb KB). SHA-256 verified!';
  }

  @override
  String get firmwareSha256Mismatch =>
      'Alert: Calculated SHA-256 hash does not match the official digest.';

  @override
  String firmwareDownloadFailed(String error) {
    return 'Download failed: $error';
  }

  @override
  String get firmwareNoBleDevice => 'No shoe connected via BLE.';

  @override
  String get firmwareSelectBinaryPrompt =>
      'Please select or load a binary file.';

  @override
  String get firmwareCorruptedSha256 =>
      'Cannot flash a binary with a corrupted SHA-256 digest.';

  @override
  String get firmwareLaunchOtaButton => 'Start OTA Update';

  @override
  String get settingsFirmwareStateConnected => ' (Connected)';

  @override
  String get settingsFirmwareStateCached => ' (Last cached version)';

  @override
  String get settingsFirmwareReadingVersion => 'Reading version...';

  @override
  String get settingsFirmwareUnavailable => 'Unavailable (connect the shoe)';

  @override
  String get settingsEventLogsSubtitle => 'View recent events';

  @override
  String get dashboardLogoutConfirmMessage =>
      'Are you sure you want to log out of your HealthKicks session?';

  @override
  String get dashboardLogoutTooltip => 'Log out';

  @override
  String get firmwareBinaryCardTitle => 'Firmware Binary File (.bin)';

  @override
  String get firmwareBinaryCardDesc =>
      'The downloaded file will be verified by cryptographic SHA-256 hash before flashing.';

  @override
  String firmwareBinaryFileMeta(String sizeKb, String version) {
    return '$sizeKb KB · Target: $version';
  }

  @override
  String firmwareSha256Verified(String hash) {
    return 'SHA-256 verified: $hash...';
  }

  @override
  String get firmwareSha256Invalid => 'SHA-256 invalid!';

  @override
  String get firmwareNoFileSelected => 'No file selected';

  @override
  String get firmwareDownloadFromCloudLabel =>
      'Download from Cloud (AWS S3) or a URL';

  @override
  String get firmwareDownloadButton => 'Download';

  @override
  String get firmwareUnknownDate => 'Unknown';

  @override
  String get firmwareCloudReleaseTitle => 'Latest Cloud Release';

  @override
  String get firmwareCheckLatestTooltip => 'Check latest version';

  @override
  String get firmwareCheckingCloud =>
      'Checking for the latest version on the server...';

  @override
  String firmwareCloudUnavailable(String error) {
    return 'Cloud information unavailable: $error';
  }

  @override
  String firmwareNewVersionAvailable(String version) {
    return 'New version available ($version)!';
  }

  @override
  String firmwareUpToDateBanner(String version) {
    return 'Your firmware is up to date ($version).';
  }

  @override
  String firmwareMetaCloudVersion(String version) {
    return '• Cloud Version: $version';
  }

  @override
  String firmwareMetaReleaseDate(String date) {
    return '• Release Date: $date';
  }

  @override
  String firmwareMetaBinarySize(String sizeKb) {
    return '• Binary Size: $sizeKb KB';
  }

  @override
  String firmwareMetaExpectedSha256(String hash) {
    return '• Expected SHA-256 Hash: $hash...';
  }

  @override
  String get calibrationShoeError =>
      'Calibration error received from the shoe.';

  @override
  String calibrationCommandFailed(String error) {
    return 'Failed to send command: $error';
  }

  @override
  String get calibrationDialogTitle => 'Attitude Calibration';

  @override
  String get calibrationBleDisconnectedWarning =>
      'Shoe not connected via BLE. Please establish a connection before starting calibration.';

  @override
  String get calibrationInstructions =>
      '1. Place the shoe on a flat, horizontal surface (sole completely flat).\n\n2. Click \"Start\". The shoe must remain completely still for 4 seconds.\n\n3. A double vibration will confirm success and persistence in memory.';

  @override
  String get calibrationMeasuring =>
      'Measuring attitude...\nDo not move the shoe.';

  @override
  String calibrationRemainingSeconds(String seconds) {
    return '$seconds s remaining';
  }

  @override
  String get calibrationSuccessMessage =>
      'Calibration successful!\nGravity alignment is now saved.';

  @override
  String get calibrationFailedFallback => 'Calibration failed.';

  @override
  String get calibrationStartButton => 'Start';

  @override
  String get calibrationFinishButton => 'Finish';

  @override
  String get logExportCopiedSnack => 'Logs copied to clipboard!';

  @override
  String logExportEmailSubject(String deviceId, String date) {
    return 'HealthKicks Event Logs - $deviceId - $date';
  }

  @override
  String get logExportEmailFailedSnack =>
      'Unable to open email app. Logs have been copied to clipboard.';

  @override
  String get logExportDialogTitle => 'Export Logs';

  @override
  String logExportEventCount(int count) {
    return 'Send $count events by email.';
  }

  @override
  String get logExportRecipientLabel => 'Recipient (optional)';

  @override
  String get logExportRecipientHint => 'e.g. support@healthkicks.fr';

  @override
  String get logExportCopyButton => 'Copy';

  @override
  String get logExportSendButton => 'Send';

  @override
  String get studioCaptureSuccessMessage => 'Capture completed successfully';

  @override
  String get studioDialogTitle => 'Studio Recording';

  @override
  String get studioRecentlyUsed => 'Recently used';

  @override
  String get studioCustomLabelField => 'Custom label';

  @override
  String get studioCustomLabelHint => 'e.g. jump_rope, squat...';

  @override
  String get studioDurationFixed => 'Duration: 5 seconds';
}
