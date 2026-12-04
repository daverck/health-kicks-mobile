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

  @override
  String get fallAlertTitleAcknowledged => 'Prise en charge confirmée';

  @override
  String get fallAlertTitleExhausted =>
      'Aucun proche n\'a répondu — Appeler le 112';

  @override
  String get fallAlertTitleEscalating => 'Alerte envoyée à vos proches';

  @override
  String get fallAlertTitlePending => 'Chute détectée — Ça va ?';

  @override
  String get fallAlertSecondsUnit => 'secondes';

  @override
  String get fallAlertPendingDesc =>
      'Sans réponse de votre part, une alerte sera envoyée à vos proches d\'urgence.';

  @override
  String fallAlertEscalatingRankTotal(int rank, int total) {
    return 'Alerte envoyée au proche n°$rank sur $total — En attente de confirmation…';
  }

  @override
  String fallAlertEscalatingRankOnly(int rank) {
    return 'Alerte envoyée au proche n°$rank — En attente de confirmation…';
  }

  @override
  String get fallAlertEscalatingGeneric =>
      'Alerte transmise — En attente de confirmation…';

  @override
  String get fallAlertDefaultContactName => 'Un proche';

  @override
  String fallAlertAcknowledgedBy(String name) {
    return 'Rassurez-vous : $name a pris en charge votre alerte';
  }

  @override
  String get fallAlertExhaustedDesc =>
      'Aucun proche n\'a pu confirmer la prise en charge dans le délai imparti. Contactez immédiatement les secours.';

  @override
  String get fallAlertCloseScreen => 'Fermer l\'écran';

  @override
  String get fallAlertImOkayCancel => 'Je vais bien (Annuler l\'alerte)';

  @override
  String get fallAlertNeedHelpNow => 'J\'ai besoin d\'aide maintenant';

  @override
  String get fallAlertCall112 => 'Appeler le 112';

  @override
  String get eventsHistoryTitle => 'Historique des Événements';

  @override
  String get eventsFilterAll => 'Tous';

  @override
  String get eventsFilterFalls => 'Chutes / Urgences';

  @override
  String get eventsFilterImpacts => 'Impacts';

  @override
  String get eventsFilterActivity => 'Activité';

  @override
  String get eventsEmptyTitle => 'Aucun événement détecté';

  @override
  String get eventsEmptySubtitle =>
      'Les alertes et événements biomécaniques enregistrés pour cette catégorie s\'afficheront ici.';

  @override
  String get eventsLoadErrorTitle => 'Erreur de chargement';

  @override
  String get eventsLoadErrorFallback => 'Une erreur réseau est survenue.';

  @override
  String get eventLogsEmptySnack => 'Le journal d\'événements est vide.';

  @override
  String get eventLogsClearDialogTitle => 'Effacer les logs';

  @override
  String get eventLogsClearDialogContent =>
      'Voulez-vous vraiment effacer tous les événements du journal local ?';

  @override
  String get eventLogsClearConfirm => 'Effacer';

  @override
  String get eventLogsScreenTitle => 'Journal d\'événements';

  @override
  String get eventLogsExportTooltip => 'Exporter par email';

  @override
  String get eventLogsClearTooltip => 'Effacer le journal';

  @override
  String get eventLogsSearchHint => 'Rechercher dans les logs...';

  @override
  String get eventLogsNoEvents => 'Aucun événement enregistré.';

  @override
  String get eventLogsNoFilterMatch => 'Aucun log ne correspond au filtre.';

  @override
  String get eventLogsLineCopied => 'Ligne de log copiée !';

  @override
  String eventLogsTotalCount(int filtered, int total) {
    return 'Total : $filtered / $total événements';
  }

  @override
  String get eventLogsScrollBottom => 'En bas';

  @override
  String get stepsHistoryScreenTitle => 'Historique des Pas';

  @override
  String get stepsSyncingSnack => 'Synchronisation des pas avec le serveur...';

  @override
  String get stepsSyncSuccessSnack => 'Synchronisation réussie !';

  @override
  String get stepsSyncPartialSnack => 'Synchronisation partielle ou reportée.';

  @override
  String get stepsSyncNowTooltip => 'Synchroniser maintenant';

  @override
  String get stepsLast7Days => '7 derniers jours';

  @override
  String get stepsLast30Days => '30 derniers jours';

  @override
  String get stepsAveragePerDay => 'Moyenne / jour';

  @override
  String get stepsBestDay => 'Meilleur jour';

  @override
  String get stepsTotalAccumulated => 'Total cumulé';

  @override
  String get stepsLegendWalk => 'Marche';

  @override
  String get stepsLegendRun => 'Course';

  @override
  String get stepsLegendStairs => 'Escaliers';

  @override
  String get stepsLegendOther => 'Autre';

  @override
  String get stepsDailyBreakdown => 'Détail par jour';

  @override
  String stepsCountLabel(int count) {
    return '$count pas';
  }

  @override
  String stepsWalkCount(int count) {
    return 'Marche: $count';
  }

  @override
  String stepsRunCount(int count) {
    return 'Course: $count';
  }

  @override
  String stepsStairsCount(int count) {
    return 'Escaliers: $count';
  }

  @override
  String stepsOtherCount(int count) {
    return 'Autre: $count';
  }

  @override
  String gatewayBleConnectedTooltip(String device, int mtu) {
    return 'Bluetooth connecté ($device, MTU: $mtu)';
  }

  @override
  String get gatewayBleScanningTooltip => 'Bluetooth : Recherche en cours...';

  @override
  String get gatewayBleConnectingTooltip => 'Bluetooth : Connexion...';

  @override
  String get gatewayBleDisconnectedTooltip => 'Bluetooth déconnecté';

  @override
  String gatewayMqttConnectedTooltip(String region) {
    return 'AWS IoT Core : Connecté (Port 443 WSS, $region)';
  }

  @override
  String get gatewayMqttDisconnectedTooltip => 'AWS IoT Core : Déconnecté';

  @override
  String gatewayShoeLabel(String deviceId) {
    return 'Chaussure $deviceId';
  }

  @override
  String get loginPlatformTagline =>
      'Plateforme d\'analyse biomécanique & passerelle IoT';

  @override
  String get loginAuthenticating => 'Authentification en cours...';

  @override
  String get loginContinueWithGoogle => 'Continuer avec Google';

  @override
  String get loginContinueWithMicrosoft => 'Continuer avec Microsoft / Azure';

  @override
  String get settingsAccountSectionHeader => 'COMPTE & PROFIL';

  @override
  String get settingsDefaultUserName => 'Utilisateur';

  @override
  String get settingsSystemInfoHeader => 'INFORMATIONS SYSTÈME';

  @override
  String get settingsMobileAppTitle => 'Application mobile';

  @override
  String get settingsFirmwareTileTitle =>
      'Firmware chaussure connectée (ESP32-S3)';

  @override
  String get settingsGatewaySectionHeader => 'PASSERELLE & CONNECTIVITÉ';

  @override
  String settingsBleConnectedMtu(int mtu) {
    return 'Connecté (MTU: $mtu)';
  }

  @override
  String get settingsBleScanning => 'Scan en cours...';

  @override
  String get settingsBleConnecting => 'Connexion en cours...';

  @override
  String settingsTargetDevice(String deviceName) {
    return 'Périphérique cible : $deviceName';
  }

  @override
  String get settingsRescanBle => 'Re-scanner';

  @override
  String get settingsCalibrateShoeAttitude =>
      'Étalonner l\'assiette du capteur';

  @override
  String get settingsMqttGatewayDesc =>
      'Passerelle WebSockets MQTT SigV4 (Port 443)';

  @override
  String get settingsReconnectCloudMqtt => 'Re-connecter Cloud MQTT';

  @override
  String get settingsFallSensitivityTitle =>
      'Sensibilité de détection des chutes';

  @override
  String get settingsFallSensitivitySubtitle =>
      'Ajustez le seuil de confiance pour déclencher les alertes';

  @override
  String get settingsBleSyncedLive => 'Synchronisé en direct avec la chaussure';

  @override
  String get settingsBleSyncOnNextConnect =>
      'Sera synchronisé dès la prochaine connexion BLE';

  @override
  String get settingsSedentaryAlertTitle => 'Alerte de sédentarité';

  @override
  String get settingsSedentaryAlertSubtitle =>
      'Vibration discrète de la chaussure après une longue période d\'immobilité';

  @override
  String get settingsDelayBeforeFirstAlert => 'Délai avant première alerte';

  @override
  String get settingsRepeatAlertsTitle => 'Répéter les alertes';

  @override
  String get settingsRepeatAlertsSubtitle =>
      'Fait re-vibrer la chaussure à intervalle régulier si vous restez assis';

  @override
  String get settingsRepeatCooldownLabel =>
      'Délai de répétition (Cooldown / Snooze)';

  @override
  String get settingsActiveSurveillanceTitle => 'Mode Surveillance Active';

  @override
  String get settingsActiveSurveillanceSubtitle =>
      'Maintient la connexion active écran éteint pour l\'enregistrement et la télémétrie';

  @override
  String get settingsActiveSurveillanceDisabledSnack =>
      'Mode Surveillance Active désactivé.';

  @override
  String get settingsActiveSurveillanceAndroidOnly =>
      'Le maintien de la passerelle BLE/MQTT avec écran éteint est actuellement réservé à Android. iOS n\'est pas supporté pour ce mode en raison des restrictions d\'arrière-plan de l\'OS.';

  @override
  String get settingsBatterySmartTitle => 'Gestion intelligente de la batterie';

  @override
  String get settingsBatterySmartDesc =>
      'Une notification permanente reste visible tant que la surveillance est active.\nSi la chaussure est éteinte ou hors de portée pendant plus de 5 minutes, le service s\'arrête automatiquement pour économiser votre batterie.';

  @override
  String get settingsFallDetectionHeader => 'DÉTECTION DES CHUTES';

  @override
  String get settingsInactivityHeader => 'RAPPEL D\'INACTIVITÉ PROLONGÉE';

  @override
  String get settingsCalibrationHeader => 'CALIBRATION DU CAPTEUR (ASSIETTE)';

  @override
  String get settingsCalibrationZeroTitle =>
      'Calibration de l\'assiette (Zéro gravité)';

  @override
  String get settingsCalibrationZeroSubtitle =>
      'Recalibre l\'horizontalité et la compensation d\'inclinaison mécanique';

  @override
  String get settingsHealthIntegrationsHeader =>
      'INTÉGRATIONS SANTÉ (CONNECTIVITY)';

  @override
  String get healthConnectSubtitleDefault =>
      'Exporter les pas de la chaussure vers vos applications de santé (Google Fit, etc.)';

  @override
  String healthConnectSubtitleSynced(String time) {
    return 'Actif • Dernière synchro : $time';
  }

  @override
  String get healthConnectDisabledSnack =>
      'Synchronisation Google Health Connect désactivée.';

  @override
  String get healthConnectAndroidOnlySnack =>
      'Google Health Connect est réservé aux appareils Android.';

  @override
  String get healthConnectEnabledSnack =>
      'Synchronisation Google Health Connect activée !';

  @override
  String get healthConnectPermissionDeniedSnack =>
      'Autorisation refusée par l\'utilisateur.';

  @override
  String get healthConnectInstallTitle => 'Health Connect requis';

  @override
  String get healthConnectInstallContent =>
      'L\'application Google Health Connect n\'est pas installée sur cet appareil.\n\nSouhaitez-vous ouvrir le Google Play Store pour l\'installer et activer la synchronisation ?';

  @override
  String get healthConnectInstallLater => 'Plus tard';

  @override
  String get healthConnectInstallAction => 'Installer';

  @override
  String get firmwareUpdateScreenTitle => 'Mise à jour Firmware OTA';

  @override
  String get firmwareUpToDateTitle => 'Firmware déjà à jour';

  @override
  String firmwareUpToDateMessage(String installed, String cloud) {
    return 'La version installée sur la chaussure ($installed) est déjà identique ou plus récente que la release cloud sélectionnée ($cloud).\n\nSouhaitez-vous forcer le re-téléchargement et le flashage de cette version ?';
  }

  @override
  String get firmwareForceDownload => 'Forcer le téléchargement';

  @override
  String firmwareDownloadSuccess(String sizeKb) {
    return 'Binaire téléchargé avec succès ($sizeKb Ko). SHA-256 certifié !';
  }

  @override
  String get firmwareSha256Mismatch =>
      'Alerte : Le hash SHA-256 calculé ne correspond pas à l\'empreinte officielle.';

  @override
  String firmwareDownloadFailed(String error) {
    return 'Échec du téléchargement : $error';
  }

  @override
  String get firmwareNoBleDevice => 'Aucune chaussure connectée en BLE.';

  @override
  String get firmwareSelectBinaryPrompt =>
      'Veuillez sélectionner ou charger un fichier binaire.';

  @override
  String get firmwareCorruptedSha256 =>
      'Impossible de flasher un binaire dont l\'empreinte SHA-256 est corrompue.';

  @override
  String get firmwareLaunchOtaButton => 'Lancer la Mise à Jour OTA';

  @override
  String get settingsFirmwareStateConnected => ' (Connecté)';

  @override
  String get settingsFirmwareStateCached => ' (Dernière version mémorisée)';

  @override
  String get settingsFirmwareReadingVersion =>
      'Lecture de la version en cours...';

  @override
  String get settingsFirmwareUnavailable =>
      'Non disponible (connectez la chaussure)';

  @override
  String get settingsEventLogsSubtitle => 'Consulter les événements récents';

  @override
  String get dashboardLogoutConfirmMessage =>
      'Voulez-vous vraiment vous déconnecter de votre session HealthKicks ?';

  @override
  String get dashboardLogoutTooltip => 'Se déconnecter';

  @override
  String get firmwareBinaryCardTitle => 'Fichier Binaire Firmware (.bin)';

  @override
  String get firmwareBinaryCardDesc =>
      'Le fichier téléchargé sera vérifié par empreinte cryptographique SHA-256 avant le flashage.';

  @override
  String firmwareBinaryFileMeta(String sizeKb, String version) {
    return '$sizeKb Ko · Cible: $version';
  }

  @override
  String firmwareSha256Verified(String hash) {
    return 'SHA-256 certifié : $hash...';
  }

  @override
  String get firmwareSha256Invalid => 'SHA-256 non conforme !';

  @override
  String get firmwareNoFileSelected => 'Aucun fichier sélectionné';

  @override
  String get firmwareDownloadFromCloudLabel =>
      'Télécharger depuis le Cloud (AWS S3) ou une URL';

  @override
  String get firmwareDownloadButton => 'Télécharger';

  @override
  String get firmwareUnknownDate => 'Inconnue';

  @override
  String get firmwareCloudReleaseTitle => 'Dernière Release Cloud';

  @override
  String get firmwareCheckLatestTooltip => 'Vérifier la dernière version';

  @override
  String get firmwareCheckingCloud =>
      'Recherche de la dernière version sur le serveur...';

  @override
  String firmwareCloudUnavailable(String error) {
    return 'Information Cloud indisponible : $error';
  }

  @override
  String firmwareNewVersionAvailable(String version) {
    return 'Nouvelle version disponible ($version) !';
  }

  @override
  String firmwareUpToDateBanner(String version) {
    return 'Votre firmware est à jour ($version).';
  }

  @override
  String firmwareMetaCloudVersion(String version) {
    return '• Version Cloud : $version';
  }

  @override
  String firmwareMetaReleaseDate(String date) {
    return '• Date de publication : $date';
  }

  @override
  String firmwareMetaBinarySize(String sizeKb) {
    return '• Taille du binaire : $sizeKb Ko';
  }

  @override
  String firmwareMetaExpectedSha256(String hash) {
    return '• Empreinte SHA-256 attendue : $hash...';
  }

  @override
  String get calibrationShoeError =>
      'Erreur de calibration reçue de la chaussure.';

  @override
  String calibrationCommandFailed(String error) {
    return 'Échec de l\'envoi de la commande : $error';
  }

  @override
  String get calibrationDialogTitle => 'Calibration de l\'Assiette';

  @override
  String get calibrationBleDisconnectedWarning =>
      'Chaussure non connectée en BLE. Veuillez établir la connexion avant de lancer la calibration.';

  @override
  String get calibrationInstructions =>
      '1. Posez la chaussure sur une surface plane et horizontale (semelle bien à plat).\n\n2. Cliquez sur \"Démarrer\". La chaussure doit rester parfaitement immobile pendant 4 secondes.\n\n3. Une double vibration confirmera la réussite et la persistance en mémoire.';

  @override
  String get calibrationMeasuring =>
      'Mesure de l\'assiette en cours...\nNe bougez pas la chaussure.';

  @override
  String calibrationRemainingSeconds(String seconds) {
    return '$seconds s restantes';
  }

  @override
  String get calibrationSuccessMessage =>
      'Calibration réussie !\nL\'alignement de gravité est désormais sauvegardé.';

  @override
  String get calibrationFailedFallback => 'Échec de la calibration.';

  @override
  String get calibrationStartButton => 'Démarrer';

  @override
  String get calibrationFinishButton => 'Terminer';

  @override
  String get logExportCopiedSnack => 'Logs copiés dans le presse-papier !';

  @override
  String logExportEmailSubject(String deviceId, String date) {
    return 'Journal d\'événements HealthKicks - $deviceId - $date';
  }

  @override
  String get logExportEmailFailedSnack =>
      'Impossible d\'ouvrir l\'application email. Les logs ont été copiés dans le presse-papier.';

  @override
  String get logExportDialogTitle => 'Export du Journal';

  @override
  String logExportEventCount(int count) {
    return 'Envoyer les $count événements par email.';
  }

  @override
  String get logExportRecipientLabel => 'Destinataire (optionnel)';

  @override
  String get logExportRecipientHint => 'ex: support@healthkicks.fr';

  @override
  String get logExportCopyButton => 'Copier';

  @override
  String get logExportSendButton => 'Envoyer';

  @override
  String get studioCaptureSuccessMessage => 'Capture réalisée avec succès';

  @override
  String get studioDialogTitle => 'Enregistrement Studio';

  @override
  String get studioRecentlyUsed => 'Récemment utilisés';

  @override
  String get studioCustomLabelField => 'Libellé personnalisé';

  @override
  String get studioCustomLabelHint => 'Ex: saut_a_la_corde, squat...';

  @override
  String get studioDurationFixed => 'Durée : 5 secondes';
}
