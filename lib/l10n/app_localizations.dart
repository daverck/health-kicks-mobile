import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('nl'),
    Locale('zh'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'HealthKicks Mobile'**
  String get appName;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// No description provided for @disconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get disconnected;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Access your HealthKicks space'**
  String get loginSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get loginButton;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logout;

  /// No description provided for @dangerZone.
  ///
  /// In en, this message translates to:
  /// **'DANGER ZONE'**
  String get dangerZone;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountConfirmTitle;

  /// No description provided for @deleteAccountConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This action is irreversible. Your profile data, step history, fall alerts, and emergency contacts will be permanently deleted. Already anonymized sensor data will be dissociated from your identity.'**
  String get deleteAccountConfirmMessage;

  /// No description provided for @deleteAccountConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get deleteAccountConfirmButton;

  /// No description provided for @deleteAccountSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your account was successfully deleted.'**
  String get deleteAccountSuccess;

  /// No description provided for @deleteAccountError.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete account.'**
  String get deleteAccountError;

  /// No description provided for @sessionChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking session...'**
  String get sessionChecking;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password.'**
  String get invalidCredentials;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Gateway Dashboard'**
  String get dashboardTitle;

  /// No description provided for @bluetoothCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth Low Energy'**
  String get bluetoothCardTitle;

  /// No description provided for @cloudCardTitle.
  ///
  /// In en, this message translates to:
  /// **'AWS IoT Core Cloud'**
  String get cloudCardTitle;

  /// No description provided for @testHaptic.
  ///
  /// In en, this message translates to:
  /// **'Haptic Test'**
  String get testHaptic;

  /// No description provided for @testHapticDesc.
  ///
  /// In en, this message translates to:
  /// **'Trigger a vibrotactile pulse'**
  String get testHapticDesc;

  /// No description provided for @studioSessionButton.
  ///
  /// In en, this message translates to:
  /// **'Studio Session'**
  String get studioSessionButton;

  /// No description provided for @hapticSuccess.
  ///
  /// In en, this message translates to:
  /// **'Vibration sent successfully'**
  String get hapticSuccess;

  /// No description provided for @stepsToday.
  ///
  /// In en, this message translates to:
  /// **'Steps today'**
  String get stepsToday;

  /// Daily step goal label with target step count
  ///
  /// In en, this message translates to:
  /// **'Goal: {goal} steps'**
  String stepsGoal(int goal);

  /// No description provided for @cadence.
  ///
  /// In en, this message translates to:
  /// **'Cadence'**
  String get cadence;

  /// No description provided for @spmUnit.
  ///
  /// In en, this message translates to:
  /// **'SPM'**
  String get spmUnit;

  /// No description provided for @stepsHistory.
  ///
  /// In en, this message translates to:
  /// **'Pedometer History'**
  String get stepsHistory;

  /// No description provided for @syncSteps.
  ///
  /// In en, this message translates to:
  /// **'Sync steps'**
  String get syncSteps;

  /// No description provided for @stepsSyncSuccess.
  ///
  /// In en, this message translates to:
  /// **'Steps synchronized successfully'**
  String get stepsSyncSuccess;

  /// No description provided for @recentActivities.
  ///
  /// In en, this message translates to:
  /// **'Recent activities'**
  String get recentActivities;

  /// No description provided for @waitingDetections.
  ///
  /// In en, this message translates to:
  /// **'Waiting for detections...'**
  String get waitingDetections;

  /// No description provided for @fallBadge.
  ///
  /// In en, this message translates to:
  /// **'FALL'**
  String get fallBadge;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @bluetoothAndCloud.
  ///
  /// In en, this message translates to:
  /// **'BLUETOOTH & CLOUD'**
  String get bluetoothAndCloud;

  /// No description provided for @bluetoothFootwear.
  ///
  /// In en, this message translates to:
  /// **'Connected footwear (BLE)'**
  String get bluetoothFootwear;

  /// No description provided for @cloudIot.
  ///
  /// In en, this message translates to:
  /// **'Cloud Gateway (AWS IoT)'**
  String get cloudIot;

  /// No description provided for @scanBle.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scanBle;

  /// No description provided for @disconnectBle.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnectBle;

  /// No description provided for @reconnectMqtt.
  ///
  /// In en, this message translates to:
  /// **'Reconnect Cloud'**
  String get reconnectMqtt;

  /// No description provided for @inactivitySection.
  ///
  /// In en, this message translates to:
  /// **'PROLONGED INACTIVITY REMINDER'**
  String get inactivitySection;

  /// No description provided for @inactivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Prolonged inactivity reminder'**
  String get inactivityTitle;

  /// No description provided for @inactivityDesc.
  ///
  /// In en, this message translates to:
  /// **'Discreetly vibrates the shoe after a long period of sitting without walking'**
  String get inactivityDesc;

  /// Inactivity alert delay before triggering
  ///
  /// In en, this message translates to:
  /// **'Duration before alert: {minutes} minutes'**
  String inactivityThreshold(int minutes);

  /// Cooldown delay between repeated inactivity reminders
  ///
  /// In en, this message translates to:
  /// **'Repeat delay: {minutes} minutes'**
  String inactivityCooldown(int minutes);

  /// No description provided for @sensorCalibrationSection.
  ///
  /// In en, this message translates to:
  /// **'SENSOR CALIBRATION'**
  String get sensorCalibrationSection;

  /// No description provided for @sensorCalibrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Tilt Calibration'**
  String get sensorCalibrationTitle;

  /// No description provided for @sensorCalibrationDesc.
  ///
  /// In en, this message translates to:
  /// **'Recalibrate IMU sensor for optimal step counting and orientation'**
  String get sensorCalibrationDesc;

  /// No description provided for @calibrateAction.
  ///
  /// In en, this message translates to:
  /// **'Calibrate'**
  String get calibrateAction;

  /// No description provided for @appearanceTheme.
  ///
  /// In en, this message translates to:
  /// **'APPEARANCE & THEME'**
  String get appearanceTheme;

  /// No description provided for @themeTitle.
  ///
  /// In en, this message translates to:
  /// **'Application theme'**
  String get themeTitle;

  /// No description provided for @themeDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose light, dark, or automatic system theme.'**
  String get themeDesc;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageRegion.
  ///
  /// In en, this message translates to:
  /// **'LANGUAGE & REGION'**
  String get languageRegion;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Application language'**
  String get languageTitle;

  /// No description provided for @languageDesc.
  ///
  /// In en, this message translates to:
  /// **'Select your preferred display language.'**
  String get languageDesc;

  /// No description provided for @systemInfo.
  ///
  /// In en, this message translates to:
  /// **'SYSTEM INFORMATION'**
  String get systemInfo;

  /// No description provided for @firmwareUpdate.
  ///
  /// In en, this message translates to:
  /// **'Firmware update (OTA)'**
  String get firmwareUpdate;

  /// No description provided for @eventLogsTitle.
  ///
  /// In en, this message translates to:
  /// **'Event Logs'**
  String get eventLogsTitle;

  /// No description provided for @clearLogs.
  ///
  /// In en, this message translates to:
  /// **'Clear logs'**
  String get clearLogs;

  /// No description provided for @exportLogs.
  ///
  /// In en, this message translates to:
  /// **'Export by email'**
  String get exportLogs;

  /// No description provided for @studioTitle.
  ///
  /// In en, this message translates to:
  /// **'Studio Recording Session'**
  String get studioTitle;

  /// No description provided for @studioSubtitle.
  ///
  /// In en, this message translates to:
  /// **'High-frequency 54 Hz biomechanical capture'**
  String get studioSubtitle;

  /// No description provided for @studioActivityType.
  ///
  /// In en, this message translates to:
  /// **'Activity type'**
  String get studioActivityType;

  /// No description provided for @studioStartRecording.
  ///
  /// In en, this message translates to:
  /// **'Start recording'**
  String get studioStartRecording;

  /// Studio preparation countdown step out of 3
  ///
  /// In en, this message translates to:
  /// **'Get ready: {step}/3'**
  String studioCountdown(int step);

  /// No description provided for @studioRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording in progress...'**
  String get studioRecording;

  /// No description provided for @studioTransmitting.
  ///
  /// In en, this message translates to:
  /// **'Syncing biomechanical telemetry...'**
  String get studioTransmitting;

  /// No description provided for @studioSuccess.
  ///
  /// In en, this message translates to:
  /// **'Capture completed successfully!'**
  String get studioSuccess;

  /// No description provided for @customActivityLabel.
  ///
  /// In en, this message translates to:
  /// **'Other / Custom'**
  String get customActivityLabel;

  /// No description provided for @evtFallForward.
  ///
  /// In en, this message translates to:
  /// **'Forward fall'**
  String get evtFallForward;

  /// No description provided for @evtFallBackward.
  ///
  /// In en, this message translates to:
  /// **'Backward fall'**
  String get evtFallBackward;

  /// No description provided for @evtFallLateral.
  ///
  /// In en, this message translates to:
  /// **'Lateral fall'**
  String get evtFallLateral;

  /// No description provided for @evtFallRecovery.
  ///
  /// In en, this message translates to:
  /// **'Recovered fall'**
  String get evtFallRecovery;

  /// No description provided for @evtStandUp.
  ///
  /// In en, this message translates to:
  /// **'Standing up'**
  String get evtStandUp;

  /// No description provided for @evtFallGeneric.
  ///
  /// In en, this message translates to:
  /// **'Fall'**
  String get evtFallGeneric;

  /// No description provided for @evtFallDetected.
  ///
  /// In en, this message translates to:
  /// **'Fall detected'**
  String get evtFallDetected;

  /// No description provided for @evtFreeFall.
  ///
  /// In en, this message translates to:
  /// **'Free fall (high impact)'**
  String get evtFreeFall;

  /// No description provided for @evtHighImpact.
  ///
  /// In en, this message translates to:
  /// **'High impact'**
  String get evtHighImpact;

  /// No description provided for @evtStumbleRecover.
  ///
  /// In en, this message translates to:
  /// **'Stumble recovered'**
  String get evtStumbleRecover;

  /// No description provided for @evtProlongedImmobility.
  ///
  /// In en, this message translates to:
  /// **'Prolonged immobility'**
  String get evtProlongedImmobility;

  /// No description provided for @evtInactivityAlert.
  ///
  /// In en, this message translates to:
  /// **'Inactivity reminder'**
  String get evtInactivityAlert;

  /// No description provided for @evtWalk.
  ///
  /// In en, this message translates to:
  /// **'Walking'**
  String get evtWalk;

  /// No description provided for @evtRun.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get evtRun;

  /// No description provided for @evtStairs.
  ///
  /// In en, this message translates to:
  /// **'Stairs'**
  String get evtStairs;

  /// No description provided for @evtStairsUp.
  ///
  /// In en, this message translates to:
  /// **'Stairs (Ascent)'**
  String get evtStairsUp;

  /// No description provided for @evtStairsDown.
  ///
  /// In en, this message translates to:
  /// **'Stairs (Descent)'**
  String get evtStairsDown;

  /// No description provided for @evtCalibration.
  ///
  /// In en, this message translates to:
  /// **'Sensor calibration'**
  String get evtCalibration;

  /// No description provided for @evtIdle.
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get evtIdle;

  /// No description provided for @evtSitDown.
  ///
  /// In en, this message translates to:
  /// **'Seated'**
  String get evtSitDown;

  /// No description provided for @evtLyingSupine.
  ///
  /// In en, this message translates to:
  /// **'Lying supine'**
  String get evtLyingSupine;

  /// No description provided for @evtLyingProne.
  ///
  /// In en, this message translates to:
  /// **'Lying prone'**
  String get evtLyingProne;

  /// No description provided for @evtLyingLateral.
  ///
  /// In en, this message translates to:
  /// **'Lying lateral'**
  String get evtLyingLateral;

  /// No description provided for @evtLieDown.
  ///
  /// In en, this message translates to:
  /// **'Lie down (Transition)'**
  String get evtLieDown;

  /// No description provided for @evtJump.
  ///
  /// In en, this message translates to:
  /// **'Jump'**
  String get evtJump;

  /// No description provided for @evtActivityTransition.
  ///
  /// In en, this message translates to:
  /// **'Activity transition'**
  String get evtActivityTransition;

  /// No description provided for @studioGaugePrepare.
  ///
  /// In en, this message translates to:
  /// **'Get ready: 3... 2... 1...'**
  String get studioGaugePrepare;

  /// No description provided for @studioGaugeVibrateHint.
  ///
  /// In en, this message translates to:
  /// **'The shoe vibrates to pace the start.'**
  String get studioGaugeVibrateHint;

  /// No description provided for @studioGaugeRecording.
  ///
  /// In en, this message translates to:
  /// **'🔴 Recording in progress...'**
  String get studioGaugeRecording;

  /// No description provided for @studioGaugePerformGesture.
  ///
  /// In en, this message translates to:
  /// **'Perform the requested gesture until the bar completes.'**
  String get studioGaugePerformGesture;

  /// No description provided for @studioGaugeSyncing.
  ///
  /// In en, this message translates to:
  /// **'⚡ Synchronizing biomechanical data...'**
  String get studioGaugeSyncing;

  /// Status shown while transferring collected IMU frames
  ///
  /// In en, this message translates to:
  /// **'Transferring {count} high-frequency frames...'**
  String studioGaugeTransferringFrames(int count);

  /// No description provided for @studioGaugeReceivingFrames.
  ///
  /// In en, this message translates to:
  /// **'Receiving high-frequency frames via BLE...'**
  String get studioGaugeReceivingFrames;

  /// No description provided for @studioGaugeSuccess.
  ///
  /// In en, this message translates to:
  /// **'✅ Capture completed successfully!'**
  String get studioGaugeSuccess;

  /// Summary of synchronized IMU samples after Studio capture
  ///
  /// In en, this message translates to:
  /// **'{count} samples synchronized.'**
  String studioGaugeSamplesSynced(int count);

  /// No description provided for @studioGaugeCancelled.
  ///
  /// In en, this message translates to:
  /// **'Session cancelled'**
  String get studioGaugeCancelled;

  /// No description provided for @studioGaugeErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Studio Error'**
  String get studioGaugeErrorTitle;

  /// No description provided for @studioGaugeErrorFallback.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during capture.'**
  String get studioGaugeErrorFallback;

  /// No description provided for @fallAlertTitleAcknowledged.
  ///
  /// In en, this message translates to:
  /// **'Assistance confirmed'**
  String get fallAlertTitleAcknowledged;

  /// No description provided for @fallAlertTitleExhausted.
  ///
  /// In en, this message translates to:
  /// **'No contact responded — Call 112'**
  String get fallAlertTitleExhausted;

  /// No description provided for @fallAlertTitleEscalating.
  ///
  /// In en, this message translates to:
  /// **'Alert sent to your emergency contacts'**
  String get fallAlertTitleEscalating;

  /// No description provided for @fallAlertTitlePending.
  ///
  /// In en, this message translates to:
  /// **'Fall detected — Are you okay?'**
  String get fallAlertTitlePending;

  /// No description provided for @fallAlertSecondsUnit.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get fallAlertSecondsUnit;

  /// No description provided for @fallAlertPendingDesc.
  ///
  /// In en, this message translates to:
  /// **'If you do not respond, an alert will be sent to your emergency contacts.'**
  String get fallAlertPendingDesc;

  /// No description provided for @fallAlertEscalatingRankTotal.
  ///
  /// In en, this message translates to:
  /// **'Alert sent to contact #{rank} of {total} — Waiting for confirmation…'**
  String fallAlertEscalatingRankTotal(int rank, int total);

  /// No description provided for @fallAlertEscalatingRankOnly.
  ///
  /// In en, this message translates to:
  /// **'Alert sent to contact #{rank} — Waiting for confirmation…'**
  String fallAlertEscalatingRankOnly(int rank);

  /// No description provided for @fallAlertEscalatingGeneric.
  ///
  /// In en, this message translates to:
  /// **'Alert transmitted — Waiting for confirmation…'**
  String get fallAlertEscalatingGeneric;

  /// No description provided for @fallAlertDefaultContactName.
  ///
  /// In en, this message translates to:
  /// **'A contact'**
  String get fallAlertDefaultContactName;

  /// No description provided for @fallAlertAcknowledgedBy.
  ///
  /// In en, this message translates to:
  /// **'Rest assured: {name} has taken charge of your alert'**
  String fallAlertAcknowledgedBy(String name);

  /// No description provided for @fallAlertExhaustedDesc.
  ///
  /// In en, this message translates to:
  /// **'No contact was able to confirm assistance within the allotted time. Contact emergency services immediately.'**
  String get fallAlertExhaustedDesc;

  /// No description provided for @fallAlertCloseScreen.
  ///
  /// In en, this message translates to:
  /// **'Close screen'**
  String get fallAlertCloseScreen;

  /// No description provided for @fallAlertImOkayCancel.
  ///
  /// In en, this message translates to:
  /// **'I\'m okay (Cancel alert)'**
  String get fallAlertImOkayCancel;

  /// No description provided for @fallAlertNeedHelpNow.
  ///
  /// In en, this message translates to:
  /// **'I need help now'**
  String get fallAlertNeedHelpNow;

  /// No description provided for @fallAlertCall112.
  ///
  /// In en, this message translates to:
  /// **'Call 112'**
  String get fallAlertCall112;

  /// No description provided for @eventsHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Event History'**
  String get eventsHistoryTitle;

  /// No description provided for @eventsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get eventsFilterAll;

  /// No description provided for @eventsFilterFalls.
  ///
  /// In en, this message translates to:
  /// **'Falls / Emergencies'**
  String get eventsFilterFalls;

  /// No description provided for @eventsFilterImpacts.
  ///
  /// In en, this message translates to:
  /// **'Impacts'**
  String get eventsFilterImpacts;

  /// No description provided for @eventsFilterActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get eventsFilterActivity;

  /// No description provided for @eventsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No events detected'**
  String get eventsEmptyTitle;

  /// No description provided for @eventsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Biomechanical alerts and events recorded for this category will appear here.'**
  String get eventsEmptySubtitle;

  /// No description provided for @eventsLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Loading error'**
  String get eventsLoadErrorTitle;

  /// No description provided for @eventsLoadErrorFallback.
  ///
  /// In en, this message translates to:
  /// **'A network error occurred.'**
  String get eventsLoadErrorFallback;

  /// No description provided for @eventLogsEmptySnack.
  ///
  /// In en, this message translates to:
  /// **'The event log is empty.'**
  String get eventLogsEmptySnack;

  /// No description provided for @eventLogsClearDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear logs'**
  String get eventLogsClearDialogTitle;

  /// No description provided for @eventLogsClearDialogContent.
  ///
  /// In en, this message translates to:
  /// **'Do you really want to clear all events from the local log?'**
  String get eventLogsClearDialogContent;

  /// No description provided for @eventLogsClearConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get eventLogsClearConfirm;

  /// No description provided for @eventLogsScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Event Log'**
  String get eventLogsScreenTitle;

  /// No description provided for @eventLogsExportTooltip.
  ///
  /// In en, this message translates to:
  /// **'Export by email'**
  String get eventLogsExportTooltip;

  /// No description provided for @eventLogsClearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear log'**
  String get eventLogsClearTooltip;

  /// No description provided for @eventLogsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search logs...'**
  String get eventLogsSearchHint;

  /// No description provided for @eventLogsNoEvents.
  ///
  /// In en, this message translates to:
  /// **'No events recorded.'**
  String get eventLogsNoEvents;

  /// No description provided for @eventLogsNoFilterMatch.
  ///
  /// In en, this message translates to:
  /// **'No logs match the current filter.'**
  String get eventLogsNoFilterMatch;

  /// No description provided for @eventLogsLineCopied.
  ///
  /// In en, this message translates to:
  /// **'Log line copied!'**
  String get eventLogsLineCopied;

  /// No description provided for @eventLogsTotalCount.
  ///
  /// In en, this message translates to:
  /// **'Total: {filtered} / {total} events'**
  String eventLogsTotalCount(int filtered, int total);

  /// No description provided for @eventLogsScrollBottom.
  ///
  /// In en, this message translates to:
  /// **'Bottom'**
  String get eventLogsScrollBottom;

  /// No description provided for @stepsHistoryScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Step History'**
  String get stepsHistoryScreenTitle;

  /// No description provided for @stepsSyncingSnack.
  ///
  /// In en, this message translates to:
  /// **'Synchronizing steps with server...'**
  String get stepsSyncingSnack;

  /// No description provided for @stepsSyncSuccessSnack.
  ///
  /// In en, this message translates to:
  /// **'Synchronization successful!'**
  String get stepsSyncSuccessSnack;

  /// No description provided for @stepsSyncPartialSnack.
  ///
  /// In en, this message translates to:
  /// **'Partial or deferred synchronization.'**
  String get stepsSyncPartialSnack;

  /// No description provided for @stepsSyncNowTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get stepsSyncNowTooltip;

  /// No description provided for @stepsLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get stepsLast7Days;

  /// No description provided for @stepsLast30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get stepsLast30Days;

  /// No description provided for @stepsAveragePerDay.
  ///
  /// In en, this message translates to:
  /// **'Daily avg'**
  String get stepsAveragePerDay;

  /// No description provided for @stepsBestDay.
  ///
  /// In en, this message translates to:
  /// **'Best day'**
  String get stepsBestDay;

  /// No description provided for @stepsTotalAccumulated.
  ///
  /// In en, this message translates to:
  /// **'Cumulative total'**
  String get stepsTotalAccumulated;

  /// No description provided for @stepsLegendWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get stepsLegendWalk;

  /// No description provided for @stepsLegendRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get stepsLegendRun;

  /// No description provided for @stepsLegendStairs.
  ///
  /// In en, this message translates to:
  /// **'Stairs'**
  String get stepsLegendStairs;

  /// No description provided for @stepsLegendOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get stepsLegendOther;

  /// No description provided for @stepsDailyBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Daily breakdown'**
  String get stepsDailyBreakdown;

  /// No description provided for @stepsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} steps'**
  String stepsCountLabel(int count);

  /// No description provided for @stepsWalkCount.
  ///
  /// In en, this message translates to:
  /// **'Walk: {count}'**
  String stepsWalkCount(int count);

  /// No description provided for @stepsRunCount.
  ///
  /// In en, this message translates to:
  /// **'Run: {count}'**
  String stepsRunCount(int count);

  /// No description provided for @stepsStairsCount.
  ///
  /// In en, this message translates to:
  /// **'Stairs: {count}'**
  String stepsStairsCount(int count);

  /// No description provided for @stepsOtherCount.
  ///
  /// In en, this message translates to:
  /// **'Other: {count}'**
  String stepsOtherCount(int count);

  /// No description provided for @gatewayBleConnectedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth connected ({device}, MTU: {mtu})'**
  String gatewayBleConnectedTooltip(String device, int mtu);

  /// No description provided for @gatewayBleScanningTooltip.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth: Scanning...'**
  String get gatewayBleScanningTooltip;

  /// No description provided for @gatewayBleConnectingTooltip.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth: Connecting...'**
  String get gatewayBleConnectingTooltip;

  /// No description provided for @gatewayBleDisconnectedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth disconnected'**
  String get gatewayBleDisconnectedTooltip;

  /// No description provided for @gatewayMqttConnectedTooltip.
  ///
  /// In en, this message translates to:
  /// **'AWS IoT Core: Connected (Port 443 WSS, {region})'**
  String gatewayMqttConnectedTooltip(String region);

  /// No description provided for @gatewayMqttDisconnectedTooltip.
  ///
  /// In en, this message translates to:
  /// **'AWS IoT Core: Disconnected'**
  String get gatewayMqttDisconnectedTooltip;

  /// No description provided for @gatewayShoeLabel.
  ///
  /// In en, this message translates to:
  /// **'Shoe {deviceId}'**
  String gatewayShoeLabel(String deviceId);

  /// No description provided for @loginPlatformTagline.
  ///
  /// In en, this message translates to:
  /// **'Biomechanical analysis platform & IoT gateway'**
  String get loginPlatformTagline;

  /// No description provided for @loginAuthenticating.
  ///
  /// In en, this message translates to:
  /// **'Authenticating...'**
  String get loginAuthenticating;

  /// No description provided for @loginContinueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get loginContinueWithGoogle;

  /// No description provided for @loginContinueWithMicrosoft.
  ///
  /// In en, this message translates to:
  /// **'Continue with Microsoft / Azure'**
  String get loginContinueWithMicrosoft;

  /// No description provided for @settingsAccountSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT & PROFILE'**
  String get settingsAccountSectionHeader;

  /// No description provided for @settingsDefaultUserName.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get settingsDefaultUserName;

  /// No description provided for @settingsSystemInfoHeader.
  ///
  /// In en, this message translates to:
  /// **'SYSTEM INFORMATION'**
  String get settingsSystemInfoHeader;

  /// No description provided for @settingsMobileAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Mobile application'**
  String get settingsMobileAppTitle;

  /// No description provided for @settingsFirmwareTileTitle.
  ///
  /// In en, this message translates to:
  /// **'Connected shoe firmware (ESP32-S3)'**
  String get settingsFirmwareTileTitle;

  /// No description provided for @settingsGatewaySectionHeader.
  ///
  /// In en, this message translates to:
  /// **'GATEWAY & CONNECTIVITY'**
  String get settingsGatewaySectionHeader;

  /// No description provided for @settingsBleConnectedMtu.
  ///
  /// In en, this message translates to:
  /// **'Connected (MTU: {mtu})'**
  String settingsBleConnectedMtu(int mtu);

  /// No description provided for @settingsBleScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning...'**
  String get settingsBleScanning;

  /// No description provided for @settingsBleConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting...'**
  String get settingsBleConnecting;

  /// No description provided for @settingsTargetDevice.
  ///
  /// In en, this message translates to:
  /// **'Target device: {deviceName}'**
  String settingsTargetDevice(String deviceName);

  /// No description provided for @settingsRescanBle.
  ///
  /// In en, this message translates to:
  /// **'Re-scan'**
  String get settingsRescanBle;

  /// No description provided for @settingsCalibrateShoeAttitude.
  ///
  /// In en, this message translates to:
  /// **'Calibrate sensor attitude'**
  String get settingsCalibrateShoeAttitude;

  /// No description provided for @settingsMqttGatewayDesc.
  ///
  /// In en, this message translates to:
  /// **'WebSockets MQTT SigV4 Gateway (Port 443)'**
  String get settingsMqttGatewayDesc;

  /// No description provided for @settingsReconnectCloudMqtt.
  ///
  /// In en, this message translates to:
  /// **'Reconnect Cloud MQTT'**
  String get settingsReconnectCloudMqtt;

  /// No description provided for @settingsFallSensitivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Fall detection sensitivity'**
  String get settingsFallSensitivityTitle;

  /// No description provided for @settingsFallSensitivitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust the confidence threshold to trigger alerts'**
  String get settingsFallSensitivitySubtitle;

  /// No description provided for @settingsBleSyncedLive.
  ///
  /// In en, this message translates to:
  /// **'Synced live with the shoe'**
  String get settingsBleSyncedLive;

  /// No description provided for @settingsBleSyncOnNextConnect.
  ///
  /// In en, this message translates to:
  /// **'Will sync on next BLE connection'**
  String get settingsBleSyncOnNextConnect;

  /// No description provided for @settingsSedentaryAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Sedentary alert'**
  String get settingsSedentaryAlertTitle;

  /// No description provided for @settingsSedentaryAlertSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtle shoe vibration after a long period of immobility'**
  String get settingsSedentaryAlertSubtitle;

  /// No description provided for @settingsDelayBeforeFirstAlert.
  ///
  /// In en, this message translates to:
  /// **'Delay before first alert'**
  String get settingsDelayBeforeFirstAlert;

  /// No description provided for @settingsRepeatAlertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Repeat alerts'**
  String get settingsRepeatAlertsTitle;

  /// No description provided for @settingsRepeatAlertsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Vibrates the shoe at regular intervals if you remain seated'**
  String get settingsRepeatAlertsSubtitle;

  /// No description provided for @settingsRepeatCooldownLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat delay (Cooldown / Snooze)'**
  String get settingsRepeatCooldownLabel;

  /// No description provided for @settingsActiveSurveillanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Active Surveillance Mode'**
  String get settingsActiveSurveillanceTitle;

  /// No description provided for @settingsActiveSurveillanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keeps connection active with screen off for recording and telemetry'**
  String get settingsActiveSurveillanceSubtitle;

  /// No description provided for @settingsActiveSurveillanceDisabledSnack.
  ///
  /// In en, this message translates to:
  /// **'Active Surveillance Mode disabled.'**
  String get settingsActiveSurveillanceDisabledSnack;

  /// No description provided for @settingsActiveSurveillanceAndroidOnly.
  ///
  /// In en, this message translates to:
  /// **'Keeping the BLE/MQTT gateway active with the screen off is currently limited to Android. iOS is not supported for this mode due to OS background restrictions.'**
  String get settingsActiveSurveillanceAndroidOnly;

  /// No description provided for @settingsBatterySmartTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart battery management'**
  String get settingsBatterySmartTitle;

  /// No description provided for @settingsBatterySmartDesc.
  ///
  /// In en, this message translates to:
  /// **'A persistent notification stays visible while surveillance is active.\nIf the shoe is powered off or out of range for more than 5 minutes, the service stops automatically to save battery.'**
  String get settingsBatterySmartDesc;

  /// No description provided for @settingsFallDetectionHeader.
  ///
  /// In en, this message translates to:
  /// **'FALL DETECTION'**
  String get settingsFallDetectionHeader;

  /// No description provided for @settingsInactivityHeader.
  ///
  /// In en, this message translates to:
  /// **'PROLONGED INACTIVITY REMINDER'**
  String get settingsInactivityHeader;

  /// No description provided for @settingsCalibrationHeader.
  ///
  /// In en, this message translates to:
  /// **'SENSOR CALIBRATION (ATTITUDE)'**
  String get settingsCalibrationHeader;

  /// No description provided for @settingsCalibrationZeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Attitude calibration (Zero gravity)'**
  String get settingsCalibrationZeroTitle;

  /// No description provided for @settingsCalibrationZeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Recalibrates horizontality and mechanical tilt compensation'**
  String get settingsCalibrationZeroSubtitle;

  /// No description provided for @settingsHealthIntegrationsHeader.
  ///
  /// In en, this message translates to:
  /// **'HEALTH INTEGRATIONS (CONNECTIVITY)'**
  String get settingsHealthIntegrationsHeader;

  /// No description provided for @healthConnectSubtitleDefault.
  ///
  /// In en, this message translates to:
  /// **'Export shoe steps to your health apps (Google Fit, etc.)'**
  String get healthConnectSubtitleDefault;

  /// No description provided for @healthConnectSubtitleSynced.
  ///
  /// In en, this message translates to:
  /// **'Active • Last sync: {time}'**
  String healthConnectSubtitleSynced(String time);

  /// No description provided for @healthConnectDisabledSnack.
  ///
  /// In en, this message translates to:
  /// **'Google Health Connect sync disabled.'**
  String get healthConnectDisabledSnack;

  /// No description provided for @healthConnectAndroidOnlySnack.
  ///
  /// In en, this message translates to:
  /// **'Google Health Connect is only available on Android devices.'**
  String get healthConnectAndroidOnlySnack;

  /// No description provided for @healthConnectEnabledSnack.
  ///
  /// In en, this message translates to:
  /// **'Google Health Connect sync enabled!'**
  String get healthConnectEnabledSnack;

  /// No description provided for @healthConnectPermissionDeniedSnack.
  ///
  /// In en, this message translates to:
  /// **'Permission denied by user.'**
  String get healthConnectPermissionDeniedSnack;

  /// No description provided for @healthConnectInstallTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Connect required'**
  String get healthConnectInstallTitle;

  /// No description provided for @healthConnectInstallContent.
  ///
  /// In en, this message translates to:
  /// **'Google Health Connect is not installed on this device.\n\nWould you like to open Google Play Store to install it and enable synchronization?'**
  String get healthConnectInstallContent;

  /// No description provided for @healthConnectInstallLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get healthConnectInstallLater;

  /// No description provided for @healthConnectInstallAction.
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get healthConnectInstallAction;

  /// No description provided for @firmwareUpdateScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'OTA Firmware Update'**
  String get firmwareUpdateScreenTitle;

  /// No description provided for @firmwareUpToDateTitle.
  ///
  /// In en, this message translates to:
  /// **'Firmware already up to date'**
  String get firmwareUpToDateTitle;

  /// No description provided for @firmwareUpToDateMessage.
  ///
  /// In en, this message translates to:
  /// **'The version installed on the shoe ({installed}) is already equal to or newer than the selected cloud release ({cloud}).\n\nDo you want to force re-downloading and flashing this version?'**
  String firmwareUpToDateMessage(String installed, String cloud);

  /// No description provided for @firmwareForceDownload.
  ///
  /// In en, this message translates to:
  /// **'Force download'**
  String get firmwareForceDownload;

  /// No description provided for @firmwareDownloadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Binary downloaded successfully ({sizeKb} KB). SHA-256 verified!'**
  String firmwareDownloadSuccess(String sizeKb);

  /// No description provided for @firmwareSha256Mismatch.
  ///
  /// In en, this message translates to:
  /// **'Alert: Calculated SHA-256 hash does not match the official digest.'**
  String get firmwareSha256Mismatch;

  /// No description provided for @firmwareDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed: {error}'**
  String firmwareDownloadFailed(String error);

  /// No description provided for @firmwareNoBleDevice.
  ///
  /// In en, this message translates to:
  /// **'No shoe connected via BLE.'**
  String get firmwareNoBleDevice;

  /// No description provided for @firmwareSelectBinaryPrompt.
  ///
  /// In en, this message translates to:
  /// **'Please select or load a binary file.'**
  String get firmwareSelectBinaryPrompt;

  /// No description provided for @firmwareCorruptedSha256.
  ///
  /// In en, this message translates to:
  /// **'Cannot flash a binary with a corrupted SHA-256 digest.'**
  String get firmwareCorruptedSha256;

  /// No description provided for @firmwareLaunchOtaButton.
  ///
  /// In en, this message translates to:
  /// **'Start OTA Update'**
  String get firmwareLaunchOtaButton;

  /// No description provided for @settingsFirmwareStateConnected.
  ///
  /// In en, this message translates to:
  /// **' (Connected)'**
  String get settingsFirmwareStateConnected;

  /// No description provided for @settingsFirmwareStateCached.
  ///
  /// In en, this message translates to:
  /// **' (Last cached version)'**
  String get settingsFirmwareStateCached;

  /// No description provided for @settingsFirmwareReadingVersion.
  ///
  /// In en, this message translates to:
  /// **'Reading version...'**
  String get settingsFirmwareReadingVersion;

  /// No description provided for @settingsFirmwareUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable (connect the shoe)'**
  String get settingsFirmwareUnavailable;

  /// No description provided for @settingsEventLogsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View recent events'**
  String get settingsEventLogsSubtitle;

  /// No description provided for @dashboardLogoutConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out of your HealthKicks session?'**
  String get dashboardLogoutConfirmMessage;

  /// No description provided for @dashboardLogoutTooltip.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get dashboardLogoutTooltip;

  /// No description provided for @firmwareBinaryCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Firmware Binary File (.bin)'**
  String get firmwareBinaryCardTitle;

  /// No description provided for @firmwareBinaryCardDesc.
  ///
  /// In en, this message translates to:
  /// **'The downloaded file will be verified by cryptographic SHA-256 hash before flashing.'**
  String get firmwareBinaryCardDesc;

  /// No description provided for @firmwareBinaryFileMeta.
  ///
  /// In en, this message translates to:
  /// **'{sizeKb} KB · Target: {version}'**
  String firmwareBinaryFileMeta(String sizeKb, String version);

  /// No description provided for @firmwareSha256Verified.
  ///
  /// In en, this message translates to:
  /// **'SHA-256 verified: {hash}...'**
  String firmwareSha256Verified(String hash);

  /// No description provided for @firmwareSha256Invalid.
  ///
  /// In en, this message translates to:
  /// **'SHA-256 invalid!'**
  String get firmwareSha256Invalid;

  /// No description provided for @firmwareNoFileSelected.
  ///
  /// In en, this message translates to:
  /// **'No file selected'**
  String get firmwareNoFileSelected;

  /// No description provided for @firmwareDownloadFromCloudLabel.
  ///
  /// In en, this message translates to:
  /// **'Download from Cloud (AWS S3) or a URL'**
  String get firmwareDownloadFromCloudLabel;

  /// No description provided for @firmwareDownloadButton.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get firmwareDownloadButton;

  /// No description provided for @firmwareUnknownDate.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get firmwareUnknownDate;

  /// No description provided for @firmwareCloudReleaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Latest Cloud Release'**
  String get firmwareCloudReleaseTitle;

  /// No description provided for @firmwareCheckLatestTooltip.
  ///
  /// In en, this message translates to:
  /// **'Check latest version'**
  String get firmwareCheckLatestTooltip;

  /// No description provided for @firmwareCheckingCloud.
  ///
  /// In en, this message translates to:
  /// **'Checking for the latest version on the server...'**
  String get firmwareCheckingCloud;

  /// No description provided for @firmwareCloudUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Cloud information unavailable: {error}'**
  String firmwareCloudUnavailable(String error);

  /// No description provided for @firmwareNewVersionAvailable.
  ///
  /// In en, this message translates to:
  /// **'New version available ({version})!'**
  String firmwareNewVersionAvailable(String version);

  /// No description provided for @firmwareUpToDateBanner.
  ///
  /// In en, this message translates to:
  /// **'Your firmware is up to date ({version}).'**
  String firmwareUpToDateBanner(String version);

  /// No description provided for @firmwareMetaCloudVersion.
  ///
  /// In en, this message translates to:
  /// **'• Cloud Version: {version}'**
  String firmwareMetaCloudVersion(String version);

  /// No description provided for @firmwareMetaReleaseDate.
  ///
  /// In en, this message translates to:
  /// **'• Release Date: {date}'**
  String firmwareMetaReleaseDate(String date);

  /// No description provided for @firmwareMetaBinarySize.
  ///
  /// In en, this message translates to:
  /// **'• Binary Size: {sizeKb} KB'**
  String firmwareMetaBinarySize(String sizeKb);

  /// No description provided for @firmwareMetaExpectedSha256.
  ///
  /// In en, this message translates to:
  /// **'• Expected SHA-256 Hash: {hash}...'**
  String firmwareMetaExpectedSha256(String hash);

  /// No description provided for @calibrationShoeError.
  ///
  /// In en, this message translates to:
  /// **'Calibration error received from the shoe.'**
  String get calibrationShoeError;

  /// No description provided for @calibrationCommandFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to send command: {error}'**
  String calibrationCommandFailed(String error);

  /// No description provided for @calibrationDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Attitude Calibration'**
  String get calibrationDialogTitle;

  /// No description provided for @calibrationBleDisconnectedWarning.
  ///
  /// In en, this message translates to:
  /// **'Shoe not connected via BLE. Please establish a connection before starting calibration.'**
  String get calibrationBleDisconnectedWarning;

  /// No description provided for @calibrationInstructions.
  ///
  /// In en, this message translates to:
  /// **'1. Place the shoe on a flat, horizontal surface (sole completely flat).\n\n2. Click \"Start\". The shoe must remain completely still for 4 seconds.\n\n3. A double vibration will confirm success and persistence in memory.'**
  String get calibrationInstructions;

  /// No description provided for @calibrationMeasuring.
  ///
  /// In en, this message translates to:
  /// **'Measuring attitude...\nDo not move the shoe.'**
  String get calibrationMeasuring;

  /// No description provided for @calibrationRemainingSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s remaining'**
  String calibrationRemainingSeconds(String seconds);

  /// No description provided for @calibrationSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Calibration successful!\nGravity alignment is now saved.'**
  String get calibrationSuccessMessage;

  /// No description provided for @calibrationFailedFallback.
  ///
  /// In en, this message translates to:
  /// **'Calibration failed.'**
  String get calibrationFailedFallback;

  /// No description provided for @calibrationStartButton.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get calibrationStartButton;

  /// No description provided for @calibrationFinishButton.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get calibrationFinishButton;

  /// No description provided for @logExportCopiedSnack.
  ///
  /// In en, this message translates to:
  /// **'Logs copied to clipboard!'**
  String get logExportCopiedSnack;

  /// No description provided for @logExportEmailSubject.
  ///
  /// In en, this message translates to:
  /// **'HealthKicks Event Logs - {deviceId} - {date}'**
  String logExportEmailSubject(String deviceId, String date);

  /// No description provided for @logExportEmailFailedSnack.
  ///
  /// In en, this message translates to:
  /// **'Unable to open email app. Logs have been copied to clipboard.'**
  String get logExportEmailFailedSnack;

  /// No description provided for @logExportDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Logs'**
  String get logExportDialogTitle;

  /// No description provided for @logExportEventCount.
  ///
  /// In en, this message translates to:
  /// **'Send {count} events by email.'**
  String logExportEventCount(int count);

  /// No description provided for @logExportRecipientLabel.
  ///
  /// In en, this message translates to:
  /// **'Recipient (optional)'**
  String get logExportRecipientLabel;

  /// No description provided for @logExportRecipientHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. support@healthkicks.fr'**
  String get logExportRecipientHint;

  /// No description provided for @logExportCopyButton.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get logExportCopyButton;

  /// No description provided for @logExportSendButton.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get logExportSendButton;

  /// No description provided for @studioCaptureSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Capture completed successfully'**
  String get studioCaptureSuccessMessage;

  /// No description provided for @studioDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Studio Recording'**
  String get studioDialogTitle;

  /// No description provided for @studioRecentlyUsed.
  ///
  /// In en, this message translates to:
  /// **'Recently used'**
  String get studioRecentlyUsed;

  /// No description provided for @studioCustomLabelField.
  ///
  /// In en, this message translates to:
  /// **'Custom label'**
  String get studioCustomLabelField;

  /// No description provided for @studioCustomLabelHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. jump_rope, squat...'**
  String get studioCustomLabelHint;

  /// No description provided for @studioDurationFixed.
  ///
  /// In en, this message translates to:
  /// **'Duration: 5 seconds'**
  String get studioDurationFixed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'nl',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'nl':
      return AppLocalizationsNl();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
