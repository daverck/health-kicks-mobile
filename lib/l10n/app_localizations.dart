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
