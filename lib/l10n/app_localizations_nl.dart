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

  @override
  String get fallAlertTitleAcknowledged => 'Hulp bevestigd';

  @override
  String get fallAlertTitleExhausted =>
      'Geen contactpersoon reageerde — Bel 112';

  @override
  String get fallAlertTitleEscalating => 'Melding verzonden naar uw contacten';

  @override
  String get fallAlertTitlePending => 'Val gedetecteerd — Gaat het?';

  @override
  String get fallAlertSecondsUnit => 'seconden';

  @override
  String get fallAlertPendingDesc =>
      'Als u niet reageert, wordt er een melding naar uw noodcontacten gestuurd.';

  @override
  String fallAlertEscalatingRankTotal(int rank, int total) {
    return 'Melding verzonden naar contact #$rank van $total — Wachten op bevestiging…';
  }

  @override
  String fallAlertEscalatingRankOnly(int rank) {
    return 'Melding verzonden naar contact #$rank — Wachten op bevestiging…';
  }

  @override
  String get fallAlertEscalatingGeneric =>
      'Melding verzonden — Wachten op bevestiging…';

  @override
  String get fallAlertDefaultContactName => 'Een contactpersoon';

  @override
  String fallAlertAcknowledgedBy(String name) {
    return 'Wees gerust: $name heeft uw melding opgepakt';
  }

  @override
  String get fallAlertExhaustedDesc =>
      'Geen enkele contactpersoon kon op tijd bevestigen. Neem onmiddellijk contact op met de hulpdiensten.';

  @override
  String get fallAlertCloseScreen => 'Scherm sluiten';

  @override
  String get fallAlertImOkayCancel => 'Het gaat goed (Melding annuleren)';

  @override
  String get fallAlertNeedHelpNow => 'Ik heb nu hulp nodig';

  @override
  String get fallAlertCall112 => 'Bel 112';

  @override
  String get eventsHistoryTitle => 'Gebeurtenisgeschiedenis';

  @override
  String get eventsFilterAll => 'Alle';

  @override
  String get eventsFilterFalls => 'Vallen / Noodgevallen';

  @override
  String get eventsFilterImpacts => 'Impacts';

  @override
  String get eventsFilterActivity => 'Activiteit';

  @override
  String get eventsEmptyTitle => 'Geen gebeurtenissen gedetecteerd';

  @override
  String get eventsEmptySubtitle =>
      'Biomechanische meldingen en gebeurtenissen voor deze categorie verschijnen hier.';

  @override
  String get eventsLoadErrorTitle => 'Laadfout';

  @override
  String get eventsLoadErrorFallback => 'Er is een netwerkfout opgetreden.';

  @override
  String get eventLogsEmptySnack => 'Het gebeurtenislogboek is leeg.';

  @override
  String get eventLogsClearDialogTitle => 'Logs wissen';

  @override
  String get eventLogsClearDialogContent =>
      'Weet u zeker dat u alle gebeurtenissen uit het lokale logboek wilt wissen?';

  @override
  String get eventLogsClearConfirm => 'Wissen';

  @override
  String get eventLogsScreenTitle => 'Gebeurtenislogboek';

  @override
  String get eventLogsExportTooltip => 'Exporteren via e-mail';

  @override
  String get eventLogsClearTooltip => 'Logboek wissen';

  @override
  String get eventLogsSearchHint => 'Zoeken in logs...';

  @override
  String get eventLogsNoEvents => 'Geen gebeurtenissen geregistreerd.';

  @override
  String get eventLogsNoFilterMatch =>
      'Geen logs komen overeen met het filter.';

  @override
  String get eventLogsLineCopied => 'Logregel gekopieerd!';

  @override
  String eventLogsTotalCount(int filtered, int total) {
    return 'Totaal: $filtered / $total gebeurtenissen';
  }

  @override
  String get eventLogsScrollBottom => 'Omlaag';

  @override
  String get stepsHistoryScreenTitle => 'Stappengeschiedenis';

  @override
  String get stepsSyncingSnack => 'Stappen synchroniseren met de server...';

  @override
  String get stepsSyncSuccessSnack => 'Synchronisatie geslaagd!';

  @override
  String get stepsSyncPartialSnack =>
      'Gedeeltelijke of uitgestelde synchronisatie.';

  @override
  String get stepsSyncNowTooltip => 'Nu synchroniseren';

  @override
  String get stepsLast7Days => 'Laatste 7 dagen';

  @override
  String get stepsLast30Days => 'Laatste 30 dagen';

  @override
  String get stepsAveragePerDay => 'Gem. / dag';

  @override
  String get stepsBestDay => 'Beste dag';

  @override
  String get stepsTotalAccumulated => 'Totaal';

  @override
  String get stepsLegendWalk => 'Wandelen';

  @override
  String get stepsLegendRun => 'Hardlopen';

  @override
  String get stepsLegendStairs => 'Trappen';

  @override
  String get stepsLegendOther => 'Overig';

  @override
  String get stepsDailyBreakdown => 'Dagelijks overzicht';

  @override
  String stepsCountLabel(int count) {
    return '$count stappen';
  }

  @override
  String stepsWalkCount(int count) {
    return 'Wandelen: $count';
  }

  @override
  String stepsRunCount(int count) {
    return 'Hardlopen: $count';
  }

  @override
  String stepsStairsCount(int count) {
    return 'Trappen: $count';
  }

  @override
  String stepsOtherCount(int count) {
    return 'Overig: $count';
  }

  @override
  String gatewayBleConnectedTooltip(String device, int mtu) {
    return 'Bluetooth verbonden ($device, MTU: $mtu)';
  }

  @override
  String get gatewayBleScanningTooltip => 'Bluetooth: Zoeken...';

  @override
  String get gatewayBleConnectingTooltip => 'Bluetooth: Verbinden...';

  @override
  String get gatewayBleDisconnectedTooltip => 'Bluetooth niet verbonden';

  @override
  String gatewayMqttConnectedTooltip(String region) {
    return 'AWS IoT Core: Verbonden (Poort 443 WSS, $region)';
  }

  @override
  String get gatewayMqttDisconnectedTooltip => 'AWS IoT Core: Niet verbonden';

  @override
  String gatewayShoeLabel(String deviceId) {
    return 'Schoen $deviceId';
  }

  @override
  String get loginPlatformTagline =>
      'Biomechanisch analyseplatform & IoT-gateway';

  @override
  String get loginAuthenticating => 'Authenticeren...';

  @override
  String get loginContinueWithGoogle => 'Doorgaan met Google';

  @override
  String get loginContinueWithMicrosoft => 'Doorgaan met Microsoft / Azure';

  @override
  String get settingsAccountSectionHeader => 'ACCOUNT & PROFIEL';

  @override
  String get settingsDefaultUserName => 'Gebruiker';

  @override
  String get settingsSystemInfoHeader => 'SYSTEEMINFORMATIE';

  @override
  String get settingsMobileAppTitle => 'Mobiele applicatie';

  @override
  String get settingsFirmwareTileTitle => 'Firmware slimme schoen (ESP32-S3)';

  @override
  String get settingsGatewaySectionHeader => 'GATEWAY & CONNECTIVITEIT';

  @override
  String settingsBleConnectedMtu(int mtu) {
    return 'Verbonden (MTU: $mtu)';
  }

  @override
  String get settingsBleScanning => 'Scannen...';

  @override
  String get settingsBleConnecting => 'Verbinden...';

  @override
  String settingsTargetDevice(String deviceName) {
    return 'Doelapparaat: $deviceName';
  }

  @override
  String get settingsRescanBle => 'Opnieuw scannen';

  @override
  String get settingsCalibrateShoeAttitude => 'Sensorkanteling kalibreren';

  @override
  String get settingsMqttGatewayDesc =>
      'WebSockets MQTT SigV4-gateway (Poort 443)';

  @override
  String get settingsReconnectCloudMqtt => 'Cloud MQTT opnieuw verbinden';

  @override
  String get settingsFallSensitivityTitle => 'Gevoeligheid valdetectie';

  @override
  String get settingsFallSensitivitySubtitle =>
      'Pas de betrouwbaarheidsdrempel aan voor meldingen';

  @override
  String get settingsBleSyncedLive => 'Live gesynchroniseerd met de schoen';

  @override
  String get settingsBleSyncOnNextConnect =>
      'Wordt gesynchroniseerd bij de volgende BLE-verbinding';

  @override
  String get settingsSedentaryAlertTitle => 'Inactiviteitsmelding';

  @override
  String get settingsSedentaryAlertSubtitle =>
      'Subtiele trilling van de schoen na langdurige inactiviteit';

  @override
  String get settingsDelayBeforeFirstAlert => 'Vertraging vóór eerste melding';

  @override
  String get settingsRepeatAlertsTitle => 'Meldingen herhalen';

  @override
  String get settingsRepeatAlertsSubtitle =>
      'Laat de schoen regelmatig opnieuw trillen als u blijft zitten';

  @override
  String get settingsRepeatCooldownLabel =>
      'Herhaalinterval (Cooldown / Snooze)';

  @override
  String get settingsActiveSurveillanceTitle => 'Actieve bewakingsmodus';

  @override
  String get settingsActiveSurveillanceSubtitle =>
      'Houdt de verbinding actief met uitgeschakeld scherm voor opname en telemetrie';

  @override
  String get settingsActiveSurveillanceDisabledSnack =>
      'Actieve bewakingsmodus uitgeschakeld.';

  @override
  String get settingsActiveSurveillanceAndroidOnly =>
      'Het actief houden van de BLE/MQTT-gateway met uitgeschakeld scherm is momenteel beperkt tot Android. iOS ondersteunt deze modus niet vanwege achtergrondbeperkingen.';

  @override
  String get settingsBatterySmartTitle => 'Slim batterijbeheer';

  @override
  String get settingsBatterySmartDesc =>
      'Een permanente melding blijft zichtbaar zolang bewaking actief is.\nAls de schoen langer dan 5 minuten uitstaat of buiten bereik is, stopt de service automatisch om batterij te besparen.';

  @override
  String get settingsFallDetectionHeader => 'VALDETECTIE';

  @override
  String get settingsInactivityHeader => 'HERINNERING LANGDURIGE INACTIVITEIT';

  @override
  String get settingsCalibrationHeader => 'SENSORKALIBRATIE (HOUDING)';

  @override
  String get settingsCalibrationZeroTitle =>
      'Houdingskalibratie (Nul-zwaartekracht)';

  @override
  String get settingsCalibrationZeroSubtitle =>
      'Herkalibreert horizontaliteit en mechanische kantelcompensatie';

  @override
  String get settingsHealthIntegrationsHeader =>
      'GEZONDHEIDSINTEGRATIES (CONNECTIVITY)';

  @override
  String get healthConnectSubtitleDefault =>
      'Exporteer stappen van de schoen naar uw gezondheidsapps (Google Fit, enz.)';

  @override
  String healthConnectSubtitleSynced(String time) {
    return 'Actief • Laatste synchro: $time';
  }

  @override
  String get healthConnectDisabledSnack =>
      'Google Health Connect-synchronisatie uitgeschakeld.';

  @override
  String get healthConnectAndroidOnlySnack =>
      'Google Health Connect is alleen beschikbaar op Android-apparaten.';

  @override
  String get healthConnectEnabledSnack =>
      'Google Health Connect-synchronisatie ingeschakeld!';

  @override
  String get healthConnectPermissionDeniedSnack =>
      'Toestemming geweigerd door gebruiker.';

  @override
  String get healthConnectInstallTitle => 'Health Connect vereist';

  @override
  String get healthConnectInstallContent =>
      'Google Health Connect is niet op dit apparaat geïnstalleerd.\n\nWilt u de Google Play Store openen om het te installeren en synchronisatie in te schakelen?';

  @override
  String get healthConnectInstallLater => 'Later';

  @override
  String get healthConnectInstallAction => 'Installeren';

  @override
  String get firmwareUpdateScreenTitle => 'OTA-firmware-update';

  @override
  String get firmwareUpToDateTitle => 'Firmware al up-to-date';

  @override
  String firmwareUpToDateMessage(String installed, String cloud) {
    return 'De versie op de schoen ($installed) is al gelijk aan of nieuwer dan de geselecteerde cloudrelease ($cloud).\n\nWilt u het opnieuw downloaden en flashen forceren?';
  }

  @override
  String get firmwareForceDownload => 'Download forceren';

  @override
  String firmwareDownloadSuccess(String sizeKb) {
    return 'Binair bestand gedownload ($sizeKb KB). SHA-256 geverifieerd!';
  }

  @override
  String get firmwareSha256Mismatch =>
      'Waarschuwing: Berekende SHA-256-hash komt niet overeen met de officiële waarde.';

  @override
  String firmwareDownloadFailed(String error) {
    return 'Download mislukt: $error';
  }

  @override
  String get firmwareNoBleDevice => 'Geen schoen verbonden via BLE.';

  @override
  String get firmwareSelectBinaryPrompt =>
      'Selecteer of laad een binair bestand.';

  @override
  String get firmwareCorruptedSha256 =>
      'Kan geen binair bestand flashen met een ongeldige SHA-256-hash.';

  @override
  String get firmwareLaunchOtaButton => 'OTA-update starten';

  @override
  String get settingsFirmwareStateConnected => ' (Verbonden)';

  @override
  String get settingsFirmwareStateCached => ' (Laatst opgeslagen versie)';

  @override
  String get settingsFirmwareReadingVersion => 'Versie wordt uitgelezen...';

  @override
  String get settingsFirmwareUnavailable =>
      'Niet beschikbaar (verbind de schoen)';

  @override
  String get settingsEventLogsSubtitle => 'Recente gebeurtenissen bekijken';

  @override
  String get dashboardLogoutConfirmMessage =>
      'Weet u zeker dat u wilt uitloggen bij uw HealthKicks-sessie?';

  @override
  String get dashboardLogoutTooltip => 'Uitloggen';

  @override
  String get firmwareBinaryCardTitle => 'Firmware Binair Bestand (.bin)';

  @override
  String get firmwareBinaryCardDesc =>
      'Het gedownloade bestand wordt vóór het flashen geverifieerd met een cryptografische SHA-256-hash.';

  @override
  String firmwareBinaryFileMeta(String sizeKb, String version) {
    return '$sizeKb KB · Doel: $version';
  }

  @override
  String firmwareSha256Verified(String hash) {
    return 'SHA-256 geverifieerd: $hash...';
  }

  @override
  String get firmwareSha256Invalid => 'SHA-256 ongeldig!';

  @override
  String get firmwareNoFileSelected => 'Geen bestand geselecteerd';

  @override
  String get firmwareDownloadFromCloudLabel =>
      'Downloaden vanuit de Cloud (AWS S3) of een URL';

  @override
  String get firmwareDownloadButton => 'Downloaden';

  @override
  String get firmwareUnknownDate => 'Onbekend';

  @override
  String get firmwareCloudReleaseTitle => 'Laatste Cloud Release';

  @override
  String get firmwareCheckLatestTooltip => 'Controleren op laatste versie';

  @override
  String get firmwareCheckingCloud =>
      'Controleren op de nieuwste versie op de server...';

  @override
  String firmwareCloudUnavailable(String error) {
    return 'Cloudinformatie niet beschikbaar: $error';
  }

  @override
  String firmwareNewVersionAvailable(String version) {
    return 'Nieuwe versie beschikbaar ($version)!';
  }

  @override
  String firmwareUpToDateBanner(String version) {
    return 'Uw firmware is up-to-date ($version).';
  }

  @override
  String firmwareMetaCloudVersion(String version) {
    return '• Cloudversie: $version';
  }

  @override
  String firmwareMetaReleaseDate(String date) {
    return '• Publicatiedatum: $date';
  }

  @override
  String firmwareMetaBinarySize(String sizeKb) {
    return '• Bestandsgrootte: $sizeKb KB';
  }

  @override
  String firmwareMetaExpectedSha256(String hash) {
    return '• Verwachte SHA-256-hash: $hash...';
  }

  @override
  String get calibrationShoeError => 'Kalibratiefout ontvangen van de schoen.';

  @override
  String calibrationCommandFailed(String error) {
    return 'Verzenden van opdracht mislukt: $error';
  }

  @override
  String get calibrationDialogTitle => 'Hellingkalibratie';

  @override
  String get calibrationBleDisconnectedWarning =>
      'Schoen niet verbonden via BLE. Maak eerst verbinding voordat u de kalibratie start.';

  @override
  String get calibrationInstructions =>
      '1. Plaats de schoen op een vlak, horizontaal oppervlak (zool volledig plat).\n\n2. Klik op \"Starten\". De schoen moet gedurende 4 seconden volledig stil blijven liggen.\n\n3. Een dubbele trilling bevestigt het succes en de opslag in het geheugen.';

  @override
  String get calibrationMeasuring =>
      'Helling wordt gemeten...\nBeweeg de schoen niet.';

  @override
  String calibrationRemainingSeconds(String seconds) {
    return 'Nog $seconds s';
  }

  @override
  String get calibrationSuccessMessage =>
      'Kalibratie geslaagd!\nDe zwaartekrachtuitlijning is nu opgeslagen.';

  @override
  String get calibrationFailedFallback => 'Kalibratie mislukt.';

  @override
  String get calibrationStartButton => 'Starten';

  @override
  String get calibrationFinishButton => 'Voltooien';

  @override
  String get logExportCopiedSnack => 'Logs gekopieerd naar klembord!';

  @override
  String logExportEmailSubject(String deviceId, String date) {
    return 'HealthKicks Gebeurtenislogboek - $deviceId - $date';
  }

  @override
  String get logExportEmailFailedSnack =>
      'Kan e-mailapp niet openen. De logs zijn gekopieerd naar het klembord.';

  @override
  String get logExportDialogTitle => 'Logboek exporteren';

  @override
  String logExportEventCount(int count) {
    return '$count gebeurtenissen per e-mail verzenden.';
  }

  @override
  String get logExportRecipientLabel => 'Ontvanger (optioneel)';

  @override
  String get logExportRecipientHint => 'bijv. support@healthkicks.fr';

  @override
  String get logExportCopyButton => 'Kopiëren';

  @override
  String get logExportSendButton => 'Verzenden';

  @override
  String get studioCaptureSuccessMessage => 'Opname succesvol voltooid';

  @override
  String get studioDialogTitle => 'Studio-opname';

  @override
  String get studioRecentlyUsed => 'Recent gebruikt';

  @override
  String get studioCustomLabelField => 'Aangepast label';

  @override
  String get studioCustomLabelHint => 'Bijv. touwtjespringen, squat...';

  @override
  String get studioDurationFixed => 'Duur: 5 seconden';
}
