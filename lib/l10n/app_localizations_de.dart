// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'HealthKicks Mobil';

  @override
  String get loading => 'Laden…';

  @override
  String get save => 'Speichern';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get close => 'Schließen';

  @override
  String get retry => 'Wiederholen';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get viewAll => 'Alle anzeigen';

  @override
  String get connected => 'Verbunden';

  @override
  String get disconnected => 'Getrennt';

  @override
  String get status => 'Status';

  @override
  String get details => 'Details';

  @override
  String get error => 'Fehler';

  @override
  String get success => 'Erfolg';

  @override
  String get active => 'Aktiv';

  @override
  String get inactive => 'Inaktiv';

  @override
  String get loginTitle => 'Anmelden';

  @override
  String get loginSubtitle => 'Greifen Sie auf Ihr HealthKicks-Konto zu';

  @override
  String get emailLabel => 'E-Mail-Adresse';

  @override
  String get passwordLabel => 'Passwort';

  @override
  String get loginButton => 'Anmelden';

  @override
  String get logout => 'Abmelden';

  @override
  String get dangerZone => 'GEFAHRENZONE';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountConfirmTitle => 'Möchten Sie Ihr Konto löschen?';

  @override
  String get deleteAccountConfirmMessage =>
      'Diese Aktion kann nicht rückgängig gemacht werden. Ihre Profildaten, der Schrittverlauf, Sturzwarnungen und Notfallkontakte werden dauerhaft gelöscht. Bereits anonymisierte Sensordaten werden von Ihrer Identität getrennt.';

  @override
  String get deleteAccountConfirmButton => 'Dauerhaft löschen';

  @override
  String get deleteAccountSuccess => 'Ihr Konto wurde erfolgreich gelöscht.';

  @override
  String get deleteAccountError => 'Löschen des Kontos fehlgeschlagen.';

  @override
  String get sessionChecking => 'Sitzung wird überprüft...';

  @override
  String get invalidCredentials => 'Ungültige E-Mail-Adresse oder Passwort.';

  @override
  String get dashboardTitle => 'Gateway-Dashboard';

  @override
  String get bluetoothCardTitle => 'Bluetooth Low Energy';

  @override
  String get cloudCardTitle => 'AWS IoT Core Cloud';

  @override
  String get testHaptic => 'Haptik-Test';

  @override
  String get testHapticDesc => 'Vibrationsimpuls auslösen';

  @override
  String get studioSessionButton => 'Studio-Sitzung';

  @override
  String get hapticSuccess => 'Vibration erfolgreich gesendet';

  @override
  String get stepsToday => 'Schritte heute';

  @override
  String stepsGoal(int goal) {
    return 'Ziel: $goal Schritte';
  }

  @override
  String get cadence => 'Kadenz';

  @override
  String get spmUnit => 'SPM';

  @override
  String get stepsHistory => 'Schrittverlauf';

  @override
  String get syncSteps => 'Schritte synchronisieren';

  @override
  String get stepsSyncSuccess => 'Schritte erfolgreich synchronisiert';

  @override
  String get recentActivities => 'Aktuelle Aktivitäten';

  @override
  String get waitingDetections => 'Warten auf Erkennungen...';

  @override
  String get fallBadge => 'STURZ';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get bluetoothAndCloud => 'BLUETOOTH & CLOUD';

  @override
  String get bluetoothFootwear => 'Verbundener Schuh (BLE)';

  @override
  String get cloudIot => 'Cloud-Gateway (AWS IoT)';

  @override
  String get scanBle => 'Suchen';

  @override
  String get disconnectBle => 'Trennen';

  @override
  String get reconnectMqtt => 'Cloud neu verbinden';

  @override
  String get inactivitySection => 'INAKTIVITÄTS-ERINNERUNG';

  @override
  String get inactivityTitle => 'Erinnerung bei langer Inaktivität';

  @override
  String get inactivityDesc =>
      'Lässt den Schuh nach längerem Sitzen ohne Bewegung dezent vibrieren';

  @override
  String inactivityThreshold(int minutes) {
    return 'Dauer vor Alarm: $minutes Minuten';
  }

  @override
  String inactivityCooldown(int minutes) {
    return 'Wiederholungsverzögerung: $minutes Minuten';
  }

  @override
  String get sensorCalibrationSection => 'SENSOR-KALIBRIERUNG';

  @override
  String get sensorCalibrationTitle => 'Neigungskalibrierung';

  @override
  String get sensorCalibrationDesc =>
      'Kalibrieren Sie den IMU-Sensor für optimale Schritterkennung';

  @override
  String get calibrateAction => 'Kalibrieren';

  @override
  String get appearanceTheme => 'ERSCHEINUNGSBILD & THEMA';

  @override
  String get themeTitle => 'App-Thema';

  @override
  String get themeDesc => 'Wählen Sie helles, dunkles oder System-Design.';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get languageRegion => 'SPRACHE & REGION';

  @override
  String get languageTitle => 'App-Sprache';

  @override
  String get languageDesc => 'Wählen Sie Ihre bevorzugte Anzeigesprache.';

  @override
  String get systemInfo => 'SYSTEMINFORMATIONEN';

  @override
  String get firmwareUpdate => 'Firmware-Aktualisierung (OTA)';

  @override
  String get eventLogsTitle => 'Ereignisprotokoll';

  @override
  String get clearLogs => 'Protokoll löschen';

  @override
  String get exportLogs => 'Per E-Mail exportieren';

  @override
  String get studioTitle => 'Studio-Aufnahmesitzung';

  @override
  String get studioSubtitle => 'Hochfrequente biomechanische 54-Hz-Erfassung';

  @override
  String get studioActivityType => 'Aktivitätstyp';

  @override
  String get studioStartRecording => 'Aufnahme starten';

  @override
  String studioCountdown(int step) {
    return 'Bereitmachen: $step/3';
  }

  @override
  String get studioRecording => 'Aufnahme läuft...';

  @override
  String get studioTransmitting => 'Biomechanische Daten werden übertragen...';

  @override
  String get studioSuccess => 'Aufnahme erfolgreich abgeschlossen!';

  @override
  String get customActivityLabel => 'Andere / Benutzerdefiniert';

  @override
  String get evtFallForward => 'Sturz vorwärts';

  @override
  String get evtFallBackward => 'Sturz rückwärts';

  @override
  String get evtFallLateral => 'Seitlicher Sturz';

  @override
  String get evtFallRecovery => 'Wiederaufgerichteter Sturz';

  @override
  String get evtStandUp => 'Aufstehen';

  @override
  String get evtFallGeneric => 'Sturz';

  @override
  String get evtFallDetected => 'Sturz erkannt';

  @override
  String get evtFreeFall => 'Freier Fall (harter Aufprall)';

  @override
  String get evtHighImpact => 'Starker Aufprall';

  @override
  String get evtStumbleRecover => 'Stolpern abgefangen';

  @override
  String get evtProlongedImmobility => 'Längere Bewegungslosigkeit';

  @override
  String get evtInactivityAlert => 'Inaktivitäts-Erinnerung';

  @override
  String get evtWalk => 'Gehen';

  @override
  String get evtRun => 'Laufen';

  @override
  String get evtStairs => 'Treppen';

  @override
  String get evtStairsUp => 'Treppen (Aufwärts)';

  @override
  String get evtStairsDown => 'Treppen (Abwärts)';

  @override
  String get evtCalibration => 'Sensorkalibrierung';

  @override
  String get evtIdle => 'Ruhe / Sitzen';

  @override
  String get evtSitDown => 'Sitzend';

  @override
  String get evtLyingSupine => 'Rückenlage';

  @override
  String get evtLyingProne => 'Bauchlage';

  @override
  String get evtLyingLateral => 'Seitenlage';

  @override
  String get evtLieDown => 'Hinlegen (Übergang)';

  @override
  String get evtJump => 'Sprung';

  @override
  String get evtActivityTransition => 'Aktivitätsübergang';

  @override
  String get studioGaugePrepare => 'Mach dich bereit: 3... 2... 1...';

  @override
  String get studioGaugeVibrateHint =>
      'Der Schuh vibriert, um den Start vorzugeben.';

  @override
  String get studioGaugeRecording => '🔴 Aufnahme läuft...';

  @override
  String get studioGaugePerformGesture =>
      'Führe die gewünschte Bewegung aus, bis der Balken voll ist.';

  @override
  String get studioGaugeSyncing =>
      '⚡ Biomechanische Daten werden synchronisiert...';

  @override
  String studioGaugeTransferringFrames(int count) {
    return '$count Hochfrequenz-Frames werden übertragen...';
  }

  @override
  String get studioGaugeReceivingFrames =>
      'Hochfrequenz-Frames werden über BLE empfangen...';

  @override
  String get studioGaugeSuccess => '✅ Aufnahme erfolgreich abgeschlossen!';

  @override
  String studioGaugeSamplesSynced(int count) {
    return '$count Messwerte synchronisiert.';
  }

  @override
  String get studioGaugeCancelled => 'Sitzung abgebrochen';

  @override
  String get studioGaugeErrorTitle => 'Studio-Fehler';

  @override
  String get studioGaugeErrorFallback =>
      'Während der Aufnahme ist ein Fehler aufgetreten.';

  @override
  String get fallAlertTitleAcknowledged => 'Hilfe bestätigt';

  @override
  String get fallAlertTitleExhausted =>
      'Kein Kontakt hat geantwortet — 112 anrufen';

  @override
  String get fallAlertTitleEscalating => 'Alarm an Ihre Kontakte gesendet';

  @override
  String get fallAlertTitlePending => 'Sturz erkannt — Geht es Ihnen gut?';

  @override
  String get fallAlertSecondsUnit => 'Sekunden';

  @override
  String get fallAlertPendingDesc =>
      'Ohne Ihre Antwort wird ein Alarm an Ihre Notfallkontakte gesendet.';

  @override
  String fallAlertEscalatingRankTotal(int rank, int total) {
    return 'Alarm an Kontakt Nr. $rank von $total gesendet — Warten auf Bestätigung…';
  }

  @override
  String fallAlertEscalatingRankOnly(int rank) {
    return 'Alarm an Kontakt Nr. $rank gesendet — Warten auf Bestätigung…';
  }

  @override
  String get fallAlertEscalatingGeneric =>
      'Alarm übermittelt — Warten auf Bestätigung…';

  @override
  String get fallAlertDefaultContactName => 'Ein Kontakt';

  @override
  String fallAlertAcknowledgedBy(String name) {
    return 'Seien Sie beruhigt: $name hat Ihren Alarm übernommen';
  }

  @override
  String get fallAlertExhaustedDesc =>
      'Kein Kontakt konnte rechtzeitig Hilfe bestätigen. Kontaktieren Sie sofort den Rettungsdienst.';

  @override
  String get fallAlertCloseScreen => 'Bildschirm schließen';

  @override
  String get fallAlertImOkayCancel => 'Mir geht es gut (Alarm abbrechen)';

  @override
  String get fallAlertNeedHelpNow => 'Ich brauche jetzt Hilfe';

  @override
  String get fallAlertCall112 => '112 anrufen';

  @override
  String get eventsHistoryTitle => 'Ereignisverlauf';

  @override
  String get eventsFilterAll => 'Alle';

  @override
  String get eventsFilterFalls => 'Stürze / Notfälle';

  @override
  String get eventsFilterImpacts => 'Aufpralle';

  @override
  String get eventsFilterActivity => 'Aktivität';

  @override
  String get eventsEmptyTitle => 'Keine Ereignisse erkannt';

  @override
  String get eventsEmptySubtitle =>
      'Biomechanische Alarme und Ereignisse dieser Kategorie werden hier angezeigt.';

  @override
  String get eventsLoadErrorTitle => 'Ladefehler';

  @override
  String get eventsLoadErrorFallback => 'Ein Netzwerkfehler ist aufgetreten.';

  @override
  String get eventLogsEmptySnack => 'Das Ereignisprotokoll ist leer.';

  @override
  String get eventLogsClearDialogTitle => 'Protokolle löschen';

  @override
  String get eventLogsClearDialogContent =>
      'Möchten Sie wirklich alle Ereignisse aus dem lokalen Protokoll löschen?';

  @override
  String get eventLogsClearConfirm => 'Löschen';

  @override
  String get eventLogsScreenTitle => 'Ereignisprotokoll';

  @override
  String get eventLogsExportTooltip => 'Per E-Mail exportieren';

  @override
  String get eventLogsClearTooltip => 'Protokoll löschen';

  @override
  String get eventLogsSearchHint => 'Protokolle durchsuchen...';

  @override
  String get eventLogsNoEvents => 'Keine Ereignisse aufgezeichnet.';

  @override
  String get eventLogsNoFilterMatch =>
      'Keine Protokolle entsprechen dem Filter.';

  @override
  String get eventLogsLineCopied => 'Protokollzeile kopiert!';

  @override
  String eventLogsTotalCount(int filtered, int total) {
    return 'Gesamt: $filtered / $total Ereignisse';
  }

  @override
  String get eventLogsScrollBottom => 'Nach unten';

  @override
  String get stepsHistoryScreenTitle => 'Schrittverlauf';

  @override
  String get stepsSyncingSnack =>
      'Schritte werden mit dem Server synchronisiert...';

  @override
  String get stepsSyncSuccessSnack => 'Synchronisierung erfolgreich!';

  @override
  String get stepsSyncPartialSnack =>
      'Teilweise oder verzögerte Synchronisierung.';

  @override
  String get stepsSyncNowTooltip => 'Jetzt synchronisieren';

  @override
  String get stepsLast7Days => 'Letzte 7 Tage';

  @override
  String get stepsLast30Days => 'Letzte 30 Tage';

  @override
  String get stepsAveragePerDay => 'Schnitt / Tag';

  @override
  String get stepsBestDay => 'Bester Tag';

  @override
  String get stepsTotalAccumulated => 'Gesamtsumme';

  @override
  String get stepsLegendWalk => 'Gehen';

  @override
  String get stepsLegendRun => 'Laufen';

  @override
  String get stepsLegendStairs => 'Treppen';

  @override
  String get stepsLegendOther => 'Sonstiges';

  @override
  String get stepsDailyBreakdown => 'Tagesübersicht';

  @override
  String stepsCountLabel(int count) {
    return '$count Schritte';
  }

  @override
  String stepsWalkCount(int count) {
    return 'Gehen: $count';
  }

  @override
  String stepsRunCount(int count) {
    return 'Laufen: $count';
  }

  @override
  String stepsStairsCount(int count) {
    return 'Treppen: $count';
  }

  @override
  String stepsOtherCount(int count) {
    return 'Sonstiges: $count';
  }

  @override
  String gatewayBleConnectedTooltip(String device, int mtu) {
    return 'Bluetooth verbunden ($device, MTU: $mtu)';
  }

  @override
  String get gatewayBleScanningTooltip => 'Bluetooth: Suche läuft...';

  @override
  String get gatewayBleConnectingTooltip =>
      'Bluetooth: Verbindung wird hergestellt...';

  @override
  String get gatewayBleDisconnectedTooltip => 'Bluetooth getrennt';

  @override
  String gatewayMqttConnectedTooltip(String region) {
    return 'AWS IoT Core: Verbunden (Port 443 WSS, $region)';
  }

  @override
  String get gatewayMqttDisconnectedTooltip => 'AWS IoT Core: Getrennt';

  @override
  String gatewayShoeLabel(String deviceId) {
    return 'Schuh $deviceId';
  }

  @override
  String get loginPlatformTagline =>
      'Biomechanische Analyseplattform & IoT-Gateway';

  @override
  String get loginAuthenticating => 'Authentifizierung läuft...';

  @override
  String get loginContinueWithGoogle => 'Mit Google fortfahren';

  @override
  String get loginContinueWithMicrosoft => 'Mit Microsoft / Azure fortfahren';

  @override
  String get settingsAccountSectionHeader => 'KONTO & PROFIL';

  @override
  String get settingsDefaultUserName => 'Benutzer';

  @override
  String get settingsSystemInfoHeader => 'SYSTEMINFORMATIONEN';

  @override
  String get settingsMobileAppTitle => 'Mobile Anwendung';

  @override
  String get settingsFirmwareTileTitle =>
      'Firmware des vernetzten Schuhs (ESP32-S3)';

  @override
  String get settingsGatewaySectionHeader => 'GATEWAY & KONNEKTIVITÄT';

  @override
  String settingsBleConnectedMtu(int mtu) {
    return 'Verbunden (MTU: $mtu)';
  }

  @override
  String get settingsBleScanning => 'Suche läuft...';

  @override
  String get settingsBleConnecting => 'Verbindung läuft...';

  @override
  String settingsTargetDevice(String deviceName) {
    return 'Zielgerät: $deviceName';
  }

  @override
  String get settingsRescanBle => 'Erneut scannen';

  @override
  String get settingsCalibrateShoeAttitude => 'Sensorlage kalibrieren';

  @override
  String get settingsMqttGatewayDesc =>
      'WebSockets MQTT SigV4-Gateway (Port 443)';

  @override
  String get settingsReconnectCloudMqtt => 'Cloud-MQTT neu verbinden';

  @override
  String get settingsFallSensitivityTitle =>
      'Empfindlichkeit der Sturzerkennung';

  @override
  String get settingsFallSensitivitySubtitle =>
      'Passen Sie die Konfidenzschwelle für Alarme an';

  @override
  String get settingsBleSyncedLive => 'Live mit dem Schuh synchronisiert';

  @override
  String get settingsBleSyncOnNextConnect =>
      'Wird bei der nächsten BLE-Verbindung synchronisiert';

  @override
  String get settingsSedentaryAlertTitle => 'Bewegungsmangel-Hinweis';

  @override
  String get settingsSedentaryAlertSubtitle =>
      'Dezente Schuhvibration nach längerer Bewegungslosigkeit';

  @override
  String get settingsDelayBeforeFirstAlert => 'Verzögerung vor erstem Hinweis';

  @override
  String get settingsRepeatAlertsTitle => 'Hinweise wiederholen';

  @override
  String get settingsRepeatAlertsSubtitle =>
      'Lässt den Schuh regelmäßig erneut vibrieren, wenn Sie sitzen bleiben';

  @override
  String get settingsRepeatCooldownLabel =>
      'Wiederholungsintervall (Cooldown / Snooze)';

  @override
  String get settingsActiveSurveillanceTitle => 'Aktiver Überwachungsmodus';

  @override
  String get settingsActiveSurveillanceSubtitle =>
      'Hält die Verbindung bei ausgeschaltetem Bildschirm für Aufzeichnung und Telemetrie aktiv';

  @override
  String get settingsActiveSurveillanceDisabledSnack =>
      'Aktiver Überwachungsmodus deaktiviert.';

  @override
  String get settingsActiveSurveillanceAndroidOnly =>
      'Der Betrieb des BLE/MQTT-Gateways bei ausgeschaltetem Bildschirm ist derzeit auf Android beschränkt. iOS unterstützt diesen Modus aufgrund von Hintergrundbeschränkungen nicht.';

  @override
  String get settingsBatterySmartTitle => 'Intelligentes Batteriemanagement';

  @override
  String get settingsBatterySmartDesc =>
      'Eine dauerhafte Benachrichtigung bleibt sichtbar, solange die Überwachung aktiv ist.\nIst der Schuh länger als 5 Minuten ausgeschaltet oder außer Reichweite, stoppt der Dienst automatisch, um Akku zu sparen.';

  @override
  String get settingsFallDetectionHeader => 'STURZERKENNUNG';

  @override
  String get settingsInactivityHeader => 'ERINNERUNG BEI LÄNGERER INAKTIVITÄT';

  @override
  String get settingsCalibrationHeader => 'SENSORKALIBRIERUNG (LAGE)';

  @override
  String get settingsCalibrationZeroTitle => 'Lagekalibrierung (Nullpunkt)';

  @override
  String get settingsCalibrationZeroSubtitle =>
      'Kalibriert Horizontalität und mechanische Neigungskompensation neu';

  @override
  String get settingsHealthIntegrationsHeader =>
      'GESUNDHEITSINTEGRATIONEN (CONNECTIVITY)';

  @override
  String get healthConnectSubtitleDefault =>
      'Schritte des Schuhs in Ihre Gesundheits-Apps (Google Fit usw.) exportieren';

  @override
  String healthConnectSubtitleSynced(String time) {
    return 'Aktiv • Letzte Synchronisierung: $time';
  }

  @override
  String get healthConnectDisabledSnack =>
      'Google Health Connect-Synchronisierung deaktiviert.';

  @override
  String get healthConnectAndroidOnlySnack =>
      'Google Health Connect ist nur für Android-Geräte verfügbar.';

  @override
  String get healthConnectEnabledSnack =>
      'Google Health Connect-Synchronisierung aktiviert!';

  @override
  String get healthConnectPermissionDeniedSnack =>
      'Berechtigung vom Benutzer verweigert.';

  @override
  String get healthConnectInstallTitle => 'Health Connect erforderlich';

  @override
  String get healthConnectInstallContent =>
      'Google Health Connect ist auf diesem Gerät nicht installiert.\n\nMöchten Sie den Google Play Store öffnen, um es zu installieren und die Synchronisierung zu aktivieren?';

  @override
  String get healthConnectInstallLater => 'Später';

  @override
  String get healthConnectInstallAction => 'Installieren';

  @override
  String get firmwareUpdateScreenTitle => 'OTA-Firmware-Update';

  @override
  String get firmwareUpToDateTitle => 'Firmware bereits aktuell';

  @override
  String firmwareUpToDateMessage(String installed, String cloud) {
    return 'Die auf dem Schuh installierte Version ($installed) ist bereits gleich oder neuer als die ausgewählte Cloud-Version ($cloud).\n\nMöchten Sie das erneute Herunterladen und Flashen erzwingen?';
  }

  @override
  String get firmwareForceDownload => 'Download erzwingen';

  @override
  String firmwareDownloadSuccess(String sizeKb) {
    return 'Binärdatei erfolgreich heruntergeladen ($sizeKb KB). SHA-256 verifiziert!';
  }

  @override
  String get firmwareSha256Mismatch =>
      'Warnung: Der berechnete SHA-256-Hash stimmt nicht mit dem offiziellen Wert überein.';

  @override
  String firmwareDownloadFailed(String error) {
    return 'Download fehlgeschlagen: $error';
  }

  @override
  String get firmwareNoBleDevice => 'Kein Schuh über BLE verbunden.';

  @override
  String get firmwareSelectBinaryPrompt =>
      'Bitte wählen oder laden Sie eine Binärdatei.';

  @override
  String get firmwareCorruptedSha256 =>
      'Eine Binärdatei mit beschädigtem SHA-256-Hash kann nicht geflasht werden.';

  @override
  String get firmwareLaunchOtaButton => 'OTA-Update starten';

  @override
  String get settingsFirmwareStateConnected => ' (Verbunden)';

  @override
  String get settingsFirmwareStateCached => ' (Zuletzt gespeicherte Version)';

  @override
  String get settingsFirmwareReadingVersion => 'Version wird gelesen...';

  @override
  String get settingsFirmwareUnavailable => 'Nicht verfügbar (Schuh verbinden)';

  @override
  String get settingsEventLogsSubtitle => 'Aktuelle Ereignisse anzeigen';

  @override
  String get dashboardLogoutConfirmMessage =>
      'Möchten Sie sich wirklich von Ihrer HealthKicks-Sitzung abmelden?';

  @override
  String get dashboardLogoutTooltip => 'Abmelden';

  @override
  String get firmwareBinaryCardTitle => 'Firmware-Binärdatei (.bin)';

  @override
  String get firmwareBinaryCardDesc =>
      'Die heruntergeladene Datei wird vor dem Flashen per kryptografischer SHA-256-Prüfsumme verifiziert.';

  @override
  String firmwareBinaryFileMeta(String sizeKb, String version) {
    return '$sizeKb KB · Ziel: $version';
  }

  @override
  String firmwareSha256Verified(String hash) {
    return 'SHA-256 verifiziert: $hash...';
  }

  @override
  String get firmwareSha256Invalid => 'SHA-256 ungültig!';

  @override
  String get firmwareNoFileSelected => 'Keine Datei ausgewählt';

  @override
  String get firmwareDownloadFromCloudLabel =>
      'Aus der Cloud (AWS S3) oder über eine URL herunterladen';

  @override
  String get firmwareDownloadButton => 'Herunterladen';

  @override
  String get firmwareUnknownDate => 'Unbekannt';

  @override
  String get firmwareCloudReleaseTitle => 'Neuestes Cloud-Release';

  @override
  String get firmwareCheckLatestTooltip => 'Nach neuester Version suchen';

  @override
  String get firmwareCheckingCloud =>
      'Suche nach der neuesten Version auf dem Server...';

  @override
  String firmwareCloudUnavailable(String error) {
    return 'Cloud-Informationen nicht verfügbar: $error';
  }

  @override
  String firmwareNewVersionAvailable(String version) {
    return 'Neue Version verfügbar ($version)!';
  }

  @override
  String firmwareUpToDateBanner(String version) {
    return 'Ihre Firmware ist aktuell ($version).';
  }

  @override
  String firmwareMetaCloudVersion(String version) {
    return '• Cloud-Version: $version';
  }

  @override
  String firmwareMetaReleaseDate(String date) {
    return '• Veröffentlichungsdatum: $date';
  }

  @override
  String firmwareMetaBinarySize(String sizeKb) {
    return '• Dateigröße: $sizeKb KB';
  }

  @override
  String firmwareMetaExpectedSha256(String hash) {
    return '• Erwartete SHA-256-Prüfsumme: $hash...';
  }

  @override
  String get calibrationShoeError => 'Kalibrierungsfehler vom Schuh empfangen.';

  @override
  String calibrationCommandFailed(String error) {
    return 'Befehl konnte nicht gesendet werden: $error';
  }

  @override
  String get calibrationDialogTitle => 'Lagekalibrierung';

  @override
  String get calibrationBleDisconnectedWarning =>
      'Schuh nicht über BLE verbunden. Bitte stellen Sie vor dem Start der Kalibrierung eine Verbindung her.';

  @override
  String get calibrationInstructions =>
      '1. Stellen Sie den Schuh auf eine ebene, horizontale Fläche (Sohle vollständig flach).\n\n2. Klicken Sie auf \"Starten\". Der Schuh muss 4 Sekunden lang vollkommen still bleiben.\n\n3. Eine doppelte Vibration bestätigt den Erfolg und die Speicherung.';

  @override
  String get calibrationMeasuring =>
      'Lage wird gemessen...\nBewegen Sie den Schuh nicht.';

  @override
  String calibrationRemainingSeconds(String seconds) {
    return 'Noch $seconds s';
  }

  @override
  String get calibrationSuccessMessage =>
      'Kalibrierung erfolgreich!\nDie Schwerkraftausrichtung ist nun gespeichert.';

  @override
  String get calibrationFailedFallback => 'Kalibrierung fehlgeschlagen.';

  @override
  String get calibrationStartButton => 'Starten';

  @override
  String get calibrationFinishButton => 'Fertigstellen';

  @override
  String get logExportCopiedSnack => 'Logs in die Zwischenablage kopiert!';

  @override
  String logExportEmailSubject(String deviceId, String date) {
    return 'HealthKicks Ereignisprotokoll - $deviceId - $date';
  }

  @override
  String get logExportEmailFailedSnack =>
      'E-Mail-App konnte nicht geöffnet werden. Die Logs wurden in die Zwischenablage kopiert.';

  @override
  String get logExportDialogTitle => 'Protokoll exportieren';

  @override
  String logExportEventCount(int count) {
    return '$count Ereignisse per E-Mail senden.';
  }

  @override
  String get logExportRecipientLabel => 'Empfänger (optional)';

  @override
  String get logExportRecipientHint => 'z. B. support@healthkicks.fr';

  @override
  String get logExportCopyButton => 'Kopieren';

  @override
  String get logExportSendButton => 'Senden';

  @override
  String get studioCaptureSuccessMessage =>
      'Aufnahme erfolgreich abgeschlossen';

  @override
  String get studioDialogTitle => 'Studio-Aufnahme';

  @override
  String get studioRecentlyUsed => 'Zuletzt verwendet';

  @override
  String get studioCustomLabelField => 'Benutzerdefinierte Bezeichnung';

  @override
  String get studioCustomLabelHint => 'z. B. seilspringen, kniebeuge...';

  @override
  String get studioDurationFixed => 'Dauer: 5 Sekunden';
}
