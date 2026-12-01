// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'HealthKicks Mobile';

  @override
  String get loading => 'Chargement…';

  @override
  String get save => 'Enregistrer';

  @override
  String get cancel => 'Annuler';

  @override
  String get close => 'Fermer';

  @override
  String get retry => 'Réessayer';

  @override
  String get refresh => 'Actualiser';

  @override
  String get confirm => 'Confirmer';

  @override
  String get viewAll => 'Voir tout';

  @override
  String get connected => 'Connecté';

  @override
  String get disconnected => 'Déconnecté';

  @override
  String get status => 'Statut';

  @override
  String get details => 'Détails';

  @override
  String get error => 'Erreur';

  @override
  String get success => 'Succès';

  @override
  String get active => 'Actif';

  @override
  String get inactive => 'Inactif';

  @override
  String get loginTitle => 'Connexion';

  @override
  String get loginSubtitle => 'Accédez à votre espace HealthKicks';

  @override
  String get emailLabel => 'Adresse email';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get loginButton => 'Se connecter';

  @override
  String get logout => 'Déconnexion';

  @override
  String get dangerZone => 'ZONE DE DANGER';

  @override
  String get deleteAccount => 'Supprimer mon compte';

  @override
  String get deleteAccountConfirmTitle => 'Supprimer votre compte ?';

  @override
  String get deleteAccountConfirmMessage =>
      'Cette action est irréversible. Vos données de profil, historiques de pas, alertes de chute et contacts d\'urgence seront définitivement supprimés. Les données de capteurs déjà anonymisées seront dissociées de votre identité.';

  @override
  String get deleteAccountConfirmButton => 'Supprimer définitivement';

  @override
  String get deleteAccountSuccess => 'Votre compte a été supprimé avec succès.';

  @override
  String get deleteAccountError => 'Échec de la suppression du compte.';

  @override
  String get sessionChecking => 'Vérification de session...';

  @override
  String get invalidCredentials => 'Email ou mot de passe invalide.';

  @override
  String get dashboardTitle => 'Tableau de bord Passerelle';

  @override
  String get bluetoothCardTitle => 'Bluetooth Low Energy';

  @override
  String get cloudCardTitle => 'AWS IoT Core Cloud';

  @override
  String get testHaptic => 'Test Haptique';

  @override
  String get testHapticDesc => 'Déclencher une impulsion vibrotactile';

  @override
  String get studioSessionButton => 'Session Studio';

  @override
  String get hapticSuccess => 'Vibration envoyée avec succès';

  @override
  String get stepsToday => 'Pas aujourd\'hui';

  @override
  String stepsGoal(int goal) {
    return 'Objectif : $goal pas';
  }

  @override
  String get cadence => 'Cadence';

  @override
  String get spmUnit => 'PPM';

  @override
  String get stepsHistory => 'Historique du Podomètre';

  @override
  String get syncSteps => 'Synchroniser les pas';

  @override
  String get stepsSyncSuccess => 'Pas synchronisés avec succès';

  @override
  String get recentActivities => 'Activités récentes';

  @override
  String get waitingDetections => 'En attente de détections...';

  @override
  String get fallBadge => 'CHUTE';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get bluetoothAndCloud => 'BLUETOOTH & CLOUD';

  @override
  String get bluetoothFootwear => 'Chaussure connectée (BLE)';

  @override
  String get cloudIot => 'Passerelle Cloud (AWS IoT)';

  @override
  String get scanBle => 'Rechercher';

  @override
  String get disconnectBle => 'Déconnecter';

  @override
  String get reconnectMqtt => 'Reconnecter Cloud';

  @override
  String get inactivitySection => 'RAPPEL D\'INACTIVITÉ PROLONGÉE';

  @override
  String get inactivityTitle => 'Rappel d\'inactivité prolongée';

  @override
  String get inactivityDesc =>
      'Fait vibrer discrètement la chaussure après une longue période assis sans marcher';

  @override
  String inactivityThreshold(int minutes) {
    return 'Durée avant alerte : $minutes minutes';
  }

  @override
  String inactivityCooldown(int minutes) {
    return 'Délai de répétition : $minutes minutes';
  }

  @override
  String get sensorCalibrationSection => 'CALIBRATION DU CAPTEUR';

  @override
  String get sensorCalibrationTitle => 'Calibration de l\'inclinaison';

  @override
  String get sensorCalibrationDesc =>
      'Réétalonnez le capteur IMU pour un comptage et une orientation optimaux';

  @override
  String get calibrateAction => 'Calibrer';

  @override
  String get appearanceTheme => 'APPARENCE & THÈME';

  @override
  String get themeTitle => 'Thème de l\'application';

  @override
  String get themeDesc =>
      'Choisissez le mode d\'affichage clair, sombre ou automatique.';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get languageRegion => 'LANGUE & RÉGION';

  @override
  String get languageTitle => 'Langue de l\'application';

  @override
  String get languageDesc =>
      'Choisissez la langue d\'affichage de l\'application.';

  @override
  String get systemInfo => 'INFORMATIONS SYSTÈME';

  @override
  String get firmwareUpdate => 'Mise à jour du firmware (OTA)';

  @override
  String get eventLogsTitle => 'Journal d\'événements';

  @override
  String get clearLogs => 'Effacer les logs';

  @override
  String get exportLogs => 'Exporter par email';

  @override
  String get studioTitle => 'Session d\'enregistrement Studio';

  @override
  String get studioSubtitle => 'Capture biomécanique haute fréquence à 54 Hz';

  @override
  String get studioActivityType => 'Type d\'activité';

  @override
  String get studioStartRecording => 'Démarrer l\'enregistrement';

  @override
  String studioCountdown(int step) {
    return 'Préparez-vous : $step/3';
  }

  @override
  String get studioRecording => 'Enregistrement en cours...';

  @override
  String get studioTransmitting =>
      'Synchronisation des données biomécaniques...';

  @override
  String get studioSuccess => 'Capture terminée avec succès !';

  @override
  String get customActivityLabel => 'Autre / Personnalisé';

  @override
  String get evtFallForward => 'Chute avant';

  @override
  String get evtFallBackward => 'Chute arrière';

  @override
  String get evtFallLateral => 'Chute latérale';

  @override
  String get evtFallRecovery => 'Chute relevée';

  @override
  String get evtStandUp => 'Relevage après chute';

  @override
  String get evtFallGeneric => 'Chute';

  @override
  String get evtFallDetected => 'Chute détectée';

  @override
  String get evtFreeFall => 'Chute libre (Impact violent)';

  @override
  String get evtHighImpact => 'Impact élevé';

  @override
  String get evtStumbleRecover => 'Trébuchement rattrapé';

  @override
  String get evtProlongedImmobility => 'Immobilité prolongée';

  @override
  String get evtInactivityAlert => 'Rappel inactivité';

  @override
  String get evtWalk => 'Marche';

  @override
  String get evtRun => 'Course';

  @override
  String get evtStairs => 'Escaliers';

  @override
  String get evtStairsUp => 'Escaliers (Montée)';

  @override
  String get evtStairsDown => 'Escaliers (Descente)';

  @override
  String get evtCalibration => 'Calibration des capteurs';

  @override
  String get evtIdle => 'Immobile';

  @override
  String get evtSitDown => 'Position assise';

  @override
  String get evtLyingSupine => 'Couché dorsal';

  @override
  String get evtLyingProne => 'Couché frontal';

  @override
  String get evtLyingLateral => 'Couché latéral';

  @override
  String get evtLieDown => 'S\'allonger (Transition)';

  @override
  String get evtJump => 'Saut';

  @override
  String get evtActivityTransition => 'Transition d\'activité';

  @override
  String get studioGaugePrepare => 'Préparez-vous : 3... 2... 1...';

  @override
  String get studioGaugeVibrateHint =>
      'La chaussure vibre pour cadencer le départ.';

  @override
  String get studioGaugeRecording => '🔴 Enregistrement en cours...';

  @override
  String get studioGaugePerformGesture =>
      'Effectuez le geste demandé jusqu\'à la fin de la barre.';

  @override
  String get studioGaugeSyncing =>
      '⚡ Synchronisation des données biomécaniques...';

  @override
  String studioGaugeTransferringFrames(int count) {
    return 'Transfert de $count trames haute fréquence...';
  }

  @override
  String get studioGaugeReceivingFrames =>
      'Réception des trames haute fréquence via BLE...';

  @override
  String get studioGaugeSuccess => '✅ Capture terminée avec succès !';

  @override
  String studioGaugeSamplesSynced(int count) {
    return '$count échantillons synchronisés.';
  }

  @override
  String get studioGaugeCancelled => 'Session annulée';

  @override
  String get studioGaugeErrorTitle => 'Erreur Studio';

  @override
  String get studioGaugeErrorFallback =>
      'Une erreur est survenue lors de la capture.';
}
