// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'HealthKicks Mobiel';

  @override
  String get loading => 'Laden…';

  @override
  String get save => 'Opslaan';

  @override
  String get cancel => 'Annuleren';

  @override
  String get close => 'Sluiten';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get refresh => 'Vernieuwen';

  @override
  String get confirm => 'Bevestigen';

  @override
  String get viewAll => 'Alles bekijken';

  @override
  String get connected => 'Verbonden';

  @override
  String get disconnected => 'Niet verbonden';

  @override
  String get status => 'Status';

  @override
  String get details => 'Details';

  @override
  String get error => 'Fout';

  @override
  String get success => 'Succes';

  @override
  String get active => 'Actief';

  @override
  String get inactive => 'Inactief';

  @override
  String get loginTitle => 'Inloggen';

  @override
  String get loginSubtitle => 'Toegang tot uw HealthKicks-ruimte';

  @override
  String get emailLabel => 'E-mailadres';

  @override
  String get passwordLabel => 'Wachtwoord';

  @override
  String get loginButton => 'Inloggen';

  @override
  String get logout => 'Uitloggen';

  @override
  String get dangerZone => 'GEVARENZONE';

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String get deleteAccountConfirmTitle => 'Uw account verwijderen?';

  @override
  String get deleteAccountConfirmMessage =>
      'Deze actie is onomkeerbaar. Uw profielgegevens, stappengeschiedenis, valwaarschuwingen en noodcontacten worden definitief verwijderd. Reeds geanonimiseerde sensorgegevens worden losgekoppeld van uw identiteit.';

  @override
  String get deleteAccountConfirmButton => 'Definitief verwijderen';

  @override
  String get deleteAccountSuccess => 'Uw account is succesvol verwijderd.';

  @override
  String get deleteAccountError => 'Account verwijderen is mislukt.';

  @override
  String get sessionChecking => 'Sessie controleren...';

  @override
  String get invalidCredentials => 'Ongeldig e-mailadres of wachtwoord.';

  @override
  String get dashboardTitle => 'Gateway Dashboard';

  @override
  String get bluetoothCardTitle => 'Bluetooth Low Energy';

  @override
  String get cloudCardTitle => 'AWS IoT Core Cloud';

  @override
  String get testHaptic => 'Haptische test';

  @override
  String get testHapticDesc => 'Een trillingspuls verzenden';

  @override
  String get studioSessionButton => 'Studio-sessie';

  @override
  String get hapticSuccess => 'Trilling succesvol verzonden';

  @override
  String get stepsToday => 'Stappen vandaag';

  @override
  String stepsGoal(int goal) {
    return 'Doel: $goal stappen';
  }

  @override
  String get cadence => 'Cadans';

  @override
  String get spmUnit => 'SPM';

  @override
  String get stepsHistory => 'Stappengeschiedenis';

  @override
  String get syncSteps => 'Stappen synchroniseren';

  @override
  String get stepsSyncSuccess => 'Stappen succesvol gesynchroniseerd';

  @override
  String get recentActivities => 'Recente activiteiten';

  @override
  String get waitingDetections => 'Wachten op detecties...';

  @override
  String get fallBadge => 'VAL';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get bluetoothAndCloud => 'BLUETOOTH & CLOUD';

  @override
  String get bluetoothFootwear => 'Verbonden schoen (BLE)';

  @override
  String get cloudIot => 'Cloud Gateway (AWS IoT)';

  @override
  String get scanBle => 'Zoeken';

  @override
  String get disconnectBle => 'Verbinding verbreken';

  @override
  String get reconnectMqtt => 'Cloud opnieuw verbinden';

  @override
  String get inactivitySection => 'HERINNERING LANGE INACTIVITEIT';

  @override
  String get inactivityTitle => 'Herinnering lange inactiviteit';

  @override
  String get inactivityDesc =>
      'Laat de schoen discreet trillen na een lange periode stilzitten';

  @override
  String inactivityThreshold(int minutes) {
    return 'Tijd voor melding: $minutes minuten';
  }

  @override
  String inactivityCooldown(int minutes) {
    return 'Herhaaltijd: $minutes minuten';
  }

  @override
  String get sensorCalibrationSection => 'SENSOR KALIBRATIE';

  @override
  String get sensorCalibrationTitle => 'Hellingshoekkalibratie';

  @override
  String get sensorCalibrationDesc =>
      'Kalibreer de IMU-sensor voor optimale stapmeting en oriëntatie';

  @override
  String get calibrateAction => 'Kalibreren';

  @override
  String get appearanceTheme => 'UITERLIJK & THEMA';

  @override
  String get themeTitle => 'Applicatiethema';

  @override
  String get themeDesc => 'Kies licht, donker of automatisch systeemthema.';

  @override
  String get themeSystem => 'Systeem';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Donker';

  @override
  String get languageRegion => 'TAAL & REGIO';

  @override
  String get languageTitle => 'Applicatietaal';

  @override
  String get languageDesc => 'Kies uw gewenste weergavetaal.';

  @override
  String get systemInfo => 'SYSTEEMINFORMATIE';

  @override
  String get firmwareUpdate => 'Firmware-update (OTA)';

  @override
  String get eventLogsTitle => 'Gebeurtenissenlogboek';

  @override
  String get clearLogs => 'Logboek wissen';

  @override
  String get exportLogs => 'Exporteren via e-mail';

  @override
  String get studioTitle => 'Studio-opnamesessie';

  @override
  String get studioSubtitle =>
      'Hoge-frequentie 54 Hz biomechanische registratie';

  @override
  String get studioActivityType => 'Type activiteit';

  @override
  String get studioStartRecording => 'Opname starten';

  @override
  String studioCountdown(int step) {
    return 'Bereid u voor: $step/3';
  }

  @override
  String get studioRecording => 'Opname bezig...';

  @override
  String get studioTransmitting => 'Biomechanische gegevens synchroniseren...';

  @override
  String get studioSuccess => 'Opname succesvol voltooid!';

  @override
  String get customActivityLabel => 'Overig / Aangepast';

  @override
  String get evtFallForward => 'Val voorover';

  @override
  String get evtFallBackward => 'Val achterover';

  @override
  String get evtFallLateral => 'Zijwaartse val';

  @override
  String get evtFallRecovery => 'Herstelde val';

  @override
  String get evtStandUp => 'Opstaan';

  @override
  String get evtFallGeneric => 'Val';

  @override
  String get evtFallDetected => 'Val gedetecteerd';

  @override
  String get evtFreeFall => 'Vrije val (zware impact)';

  @override
  String get evtHighImpact => 'Hoge impact';

  @override
  String get evtStumbleRecover => 'Herstelde struikeling';

  @override
  String get evtProlongedImmobility => 'Langdurige immobiliteit';

  @override
  String get evtInactivityAlert => 'Inactiviteitsherinnering';

  @override
  String get evtWalk => 'Lopen';

  @override
  String get evtRun => 'Hardlopen';

  @override
  String get evtStairs => 'Trappen';

  @override
  String get evtStairsUp => 'Trappen (Omhoog)';

  @override
  String get evtStairsDown => 'Trappen (Omlaag)';

  @override
  String get evtCalibration => 'Sensorkalibratie';

  @override
  String get evtIdle => 'Stilstaand / Zittend';

  @override
  String get evtSitDown => 'Zittend';

  @override
  String get evtLyingSupine => 'Rugligging';

  @override
  String get evtLyingProne => 'Buikligging';

  @override
  String get evtLyingLateral => 'Zijligging';

  @override
  String get evtLieDown => 'Gaan liggen (Overgang)';

  @override
  String get evtJump => 'Sprong';

  @override
  String get evtActivityTransition => 'Activiteitsovergang';

  @override
  String get studioGaugePrepare => 'Maak je klaar: 3... 2... 1...';

  @override
  String get studioGaugeVibrateHint =>
      'De schoen trilt om de start aan te geven.';

  @override
  String get studioGaugeRecording => '🔴 Opname bezig...';

  @override
  String get studioGaugePerformGesture =>
      'Voer de gevraagde beweging uit totdat de balk vol is.';

  @override
  String get studioGaugeSyncing =>
      '⚡ Biomechanische gegevens synchroniseren...';

  @override
  String studioGaugeTransferringFrames(int count) {
    return '$count hoogfrequente frames worden overgedragen...';
  }

  @override
  String get studioGaugeReceivingFrames =>
      'Hoogfrequente frames worden ontvangen via BLE...';

  @override
  String get studioGaugeSuccess => '✅ Opname succesvol voltooid!';

  @override
  String studioGaugeSamplesSynced(int count) {
    return '$count samples gesynchroniseerd.';
  }

  @override
  String get studioGaugeCancelled => 'Sessie geannuleerd';

  @override
  String get studioGaugeErrorTitle => 'Studio-fout';

  @override
  String get studioGaugeErrorFallback =>
      'Er is een fout opgetreden tijdens de opname.';
}
