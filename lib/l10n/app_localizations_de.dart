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
}
