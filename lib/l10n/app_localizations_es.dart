// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'HealthKicks Móvil';

  @override
  String get loading => 'Cargando…';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get close => 'Cerrar';

  @override
  String get retry => 'Reintentar';

  @override
  String get refresh => 'Actualizar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get viewAll => 'Ver todo';

  @override
  String get connected => 'Conectado';

  @override
  String get disconnected => 'Desconectado';

  @override
  String get status => 'Estado';

  @override
  String get details => 'Detalles';

  @override
  String get error => 'Error';

  @override
  String get success => 'Éxito';

  @override
  String get active => 'Activo';

  @override
  String get inactive => 'Inactivo';

  @override
  String get loginTitle => 'Iniciar Sesión';

  @override
  String get loginSubtitle => 'Acceda a su espacio HealthKicks';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get loginButton => 'Iniciar Sesión';

  @override
  String get logout => 'Cerrar Sesión';

  @override
  String get dangerZone => 'ZONA DE PELIGRO';

  @override
  String get deleteAccount => 'Eliminar mi cuenta';

  @override
  String get deleteAccountConfirmTitle => '¿Eliminar su cuenta?';

  @override
  String get deleteAccountConfirmMessage =>
      'Esta acción es irreversible. Sus datos de perfil, historial de pasos, alertas de caída y contactos de emergencia se eliminarán permanentemente. Los datos de sensores ya anonimizados se desvincularán de su identidad.';

  @override
  String get deleteAccountConfirmButton => 'Eliminar definitivamente';

  @override
  String get deleteAccountSuccess => 'Su cuenta se ha eliminado con éxito.';

  @override
  String get deleteAccountError => 'Error al eliminar la cuenta.';

  @override
  String get sessionChecking => 'Comprobando sesión...';

  @override
  String get invalidCredentials => 'Email o contraseña inválidos.';

  @override
  String get dashboardTitle => 'Panel de Control Gateway';

  @override
  String get bluetoothCardTitle => 'Bluetooth Low Energy';

  @override
  String get cloudCardTitle => 'AWS IoT Core Cloud';

  @override
  String get testHaptic => 'Prueba Háptica';

  @override
  String get testHapticDesc => 'Activar pulso vibrotáctil';

  @override
  String get studioSessionButton => 'Sesión Studio';

  @override
  String get hapticSuccess => 'Vibración enviada con éxito';

  @override
  String get stepsToday => 'Pasos hoy';

  @override
  String stepsGoal(int goal) {
    return 'Objetivo: $goal pasos';
  }

  @override
  String get cadence => 'Cadencia';

  @override
  String get spmUnit => 'PPM';

  @override
  String get stepsHistory => 'Historial del Podómetro';

  @override
  String get syncSteps => 'Sincronizar pasos';

  @override
  String get stepsSyncSuccess => 'Pasos sincronizados con éxito';

  @override
  String get recentActivities => 'Actividades recientes';

  @override
  String get waitingDetections => 'Esperando detecciones...';

  @override
  String get fallBadge => 'CAÍDA';

  @override
  String get settingsTitle => 'Configuración';

  @override
  String get bluetoothAndCloud => 'BLUETOOTH Y CLOUD';

  @override
  String get bluetoothFootwear => 'Calzado conectado (BLE)';

  @override
  String get cloudIot => 'Pasarela Cloud (AWS IoT)';

  @override
  String get scanBle => 'Buscar';

  @override
  String get disconnectBle => 'Desconectar';

  @override
  String get reconnectMqtt => 'Reconectar Cloud';

  @override
  String get inactivitySection => 'RECORDATORIO DE INACTIVIDAD';

  @override
  String get inactivityTitle => 'Recordatorio de inactividad prolongada';

  @override
  String get inactivityDesc =>
      'Vibra discretamente el calzado tras un largo periodo sentado sin caminar';

  @override
  String inactivityThreshold(int minutes) {
    return 'Tiempo antes de alerta: $minutes minutos';
  }

  @override
  String inactivityCooldown(int minutes) {
    return 'Intervalo de repetición: $minutes minutos';
  }

  @override
  String get sensorCalibrationSection => 'CALIBRACIÓN DEL SENSOR';

  @override
  String get sensorCalibrationTitle => 'Calibración de inclinación';

  @override
  String get sensorCalibrationDesc =>
      'Recalibre el sensor IMU para conteo de pasos y orientación óptimos';

  @override
  String get calibrateAction => 'Calibrar';

  @override
  String get appearanceTheme => 'APARIENCIA Y TEMA';

  @override
  String get themeTitle => 'Tema de la aplicación';

  @override
  String get themeDesc => 'Elija modo claro, oscuro o automático del sistema.';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get languageRegion => 'IDIOMA Y REGIÓN';

  @override
  String get languageTitle => 'Idioma de la aplicación';

  @override
  String get languageDesc => 'Seleccione su idioma de visualización preferido.';

  @override
  String get systemInfo => 'INFORMACIÓN DEL SISTEMA';

  @override
  String get firmwareUpdate => 'Actualización de firmware (OTA)';

  @override
  String get eventLogsTitle => 'Registro de eventos';

  @override
  String get clearLogs => 'Limpiar registros';

  @override
  String get exportLogs => 'Exportar por email';

  @override
  String get studioTitle => 'Sesión de Grabación Studio';

  @override
  String get studioSubtitle => 'Captura biomecánica de alta frecuencia a 54 Hz';

  @override
  String get studioActivityType => 'Tipo de actividad';

  @override
  String get studioStartRecording => 'Iniciar grabación';

  @override
  String studioCountdown(int step) {
    return 'Prepárese: $step/3';
  }

  @override
  String get studioRecording => 'Grabación en curso...';

  @override
  String get studioTransmitting => 'Sincronizando datos biomecánicos...';

  @override
  String get studioSuccess => '¡Captura completada con éxito!';

  @override
  String get customActivityLabel => 'Otro / Personalizado';

  @override
  String get evtFallForward => 'Caída frontal';

  @override
  String get evtFallBackward => 'Caída hacia atrás';

  @override
  String get evtFallLateral => 'Caída lateral';

  @override
  String get evtFallRecovery => 'Caída recuperada';

  @override
  String get evtStandUp => 'Levantarse';

  @override
  String get evtFallGeneric => 'Caída';

  @override
  String get evtFallDetected => 'Caída detectada';

  @override
  String get evtFreeFall => 'Caída libre (fuerte impacto)';

  @override
  String get evtHighImpact => 'Impacto elevado';

  @override
  String get evtStumbleRecover => 'Tropiezo recuperado';

  @override
  String get evtProlongedImmobility => 'Inmovilidad prolongada';

  @override
  String get evtInactivityAlert => 'Aviso de inactividad';

  @override
  String get evtWalk => 'Caminata';

  @override
  String get evtRun => 'Carrera';

  @override
  String get evtStairs => 'Escaleras';

  @override
  String get evtStairsUp => 'Escaleras (Subida)';

  @override
  String get evtStairsDown => 'Escaleras (Bajada)';

  @override
  String get evtCalibration => 'Calibración de sensores';

  @override
  String get evtIdle => 'En reposo / Sentado';

  @override
  String get evtSitDown => 'Sentado';

  @override
  String get evtLyingSupine => 'Decúbito supino';

  @override
  String get evtLyingProne => 'Decúbito prono';

  @override
  String get evtLyingLateral => 'Decúbito lateral';

  @override
  String get evtLieDown => 'Acostarse (Transición)';

  @override
  String get evtJump => 'Salto';

  @override
  String get evtActivityTransition => 'Transición de actividad';

  @override
  String get studioGaugePrepare => 'Prepárate: 3... 2... 1...';

  @override
  String get studioGaugeVibrateHint => 'El zapato vibra para marcar el inicio.';

  @override
  String get studioGaugeRecording => '🔴 Grabación en curso...';

  @override
  String get studioGaugePerformGesture =>
      'Realiza el movimiento solicitado hasta que termine la barra.';

  @override
  String get studioGaugeSyncing => '⚡ Sincronizando datos biomecánicos...';

  @override
  String studioGaugeTransferringFrames(int count) {
    return 'Transfiriendo $count tramas de alta frecuencia...';
  }

  @override
  String get studioGaugeReceivingFrames =>
      'Recibiendo tramas de alta frecuencia por BLE...';

  @override
  String get studioGaugeSuccess => '✅ ¡Captura completada con éxito!';

  @override
  String studioGaugeSamplesSynced(int count) {
    return '$count muestras sincronizadas.';
  }

  @override
  String get studioGaugeCancelled => 'Sesión cancelada';

  @override
  String get studioGaugeErrorTitle => 'Error de Studio';

  @override
  String get studioGaugeErrorFallback =>
      'Se produjo un error durante la captura.';

  @override
  String get fallAlertTitleAcknowledged => 'Asistencia confirmada';

  @override
  String get fallAlertTitleExhausted =>
      'Ningún contacto respondió — Llamar al 112';

  @override
  String get fallAlertTitleEscalating => 'Alerta enviada a tus contactos';

  @override
  String get fallAlertTitlePending => 'Caída detectada — ¿Estás bien?';

  @override
  String get fallAlertSecondsUnit => 'segundos';

  @override
  String get fallAlertPendingDesc =>
      'Si no respondes, se enviará una alerta a tus contactos de emergencia.';

  @override
  String fallAlertEscalatingRankTotal(int rank, int total) {
    return 'Alerta enviada al contacto n.º $rank de $total — Esperando confirmación…';
  }

  @override
  String fallAlertEscalatingRankOnly(int rank) {
    return 'Alerta enviada al contacto n.º $rank — Esperando confirmación…';
  }

  @override
  String get fallAlertEscalatingGeneric =>
      'Alerta transmitida — Esperando confirmación…';

  @override
  String get fallAlertDefaultContactName => 'Un contacto';

  @override
  String fallAlertAcknowledgedBy(String name) {
    return 'Tranquilo: $name se ha hecho cargo de tu alerta';
  }

  @override
  String get fallAlertExhaustedDesc =>
      'Ningún contacto pudo confirmar la asistencia a tiempo. Contacta inmediatamente con los servicios de emergencia.';

  @override
  String get fallAlertCloseScreen => 'Cerrar pantalla';

  @override
  String get fallAlertImOkayCancel => 'Estoy bien (Cancelar alerta)';

  @override
  String get fallAlertNeedHelpNow => 'Necesito ayuda ahora';

  @override
  String get fallAlertCall112 => 'Llamar al 112';

  @override
  String get eventsHistoryTitle => 'Historial de eventos';

  @override
  String get eventsFilterAll => 'Todos';

  @override
  String get eventsFilterFalls => 'Caídas / Emergencias';

  @override
  String get eventsFilterImpacts => 'Impactos';

  @override
  String get eventsFilterActivity => 'Actividad';

  @override
  String get eventsEmptyTitle => 'No se detectaron eventos';

  @override
  String get eventsEmptySubtitle =>
      'Las alertas y eventos biomecánicos registrados para esta categoría aparecerán aquí.';

  @override
  String get eventsLoadErrorTitle => 'Error de carga';

  @override
  String get eventsLoadErrorFallback => 'Se produjo un error de red.';

  @override
  String get eventLogsEmptySnack => 'El registro de eventos está vacío.';

  @override
  String get eventLogsClearDialogTitle => 'Borrar registros';

  @override
  String get eventLogsClearDialogContent =>
      '¿Seguro que deseas borrar todos los eventos del registro local?';

  @override
  String get eventLogsClearConfirm => 'Borrar';

  @override
  String get eventLogsScreenTitle => 'Registro de eventos';

  @override
  String get eventLogsExportTooltip => 'Exportar por correo';

  @override
  String get eventLogsClearTooltip => 'Borrar registro';

  @override
  String get eventLogsSearchHint => 'Buscar en los registros...';

  @override
  String get eventLogsNoEvents => 'No hay eventos registrados.';

  @override
  String get eventLogsNoFilterMatch =>
      'Ningún registro coincide con el filtro.';

  @override
  String get eventLogsLineCopied => '¡Línea de registro copiada!';

  @override
  String eventLogsTotalCount(int filtered, int total) {
    return 'Total: $filtered / $total eventos';
  }

  @override
  String get eventLogsScrollBottom => 'Abajo';

  @override
  String get stepsHistoryScreenTitle => 'Historial de pasos';

  @override
  String get stepsSyncingSnack => 'Sincronizando pasos con el servidor...';

  @override
  String get stepsSyncSuccessSnack => '¡Sincronización exitosa!';

  @override
  String get stepsSyncPartialSnack => 'Sincronización parcial o pospuesta.';

  @override
  String get stepsSyncNowTooltip => 'Sincronizar ahora';

  @override
  String get stepsLast7Days => 'Últimos 7 días';

  @override
  String get stepsLast30Days => 'Últimos 30 días';

  @override
  String get stepsAveragePerDay => 'Promedio / día';

  @override
  String get stepsBestDay => 'Mejor día';

  @override
  String get stepsTotalAccumulated => 'Total acumulado';

  @override
  String get stepsLegendWalk => 'Caminar';

  @override
  String get stepsLegendRun => 'Correr';

  @override
  String get stepsLegendStairs => 'Escaleras';

  @override
  String get stepsLegendOther => 'Otro';

  @override
  String get stepsDailyBreakdown => 'Detalle por día';

  @override
  String stepsCountLabel(int count) {
    return '$count pasos';
  }

  @override
  String stepsWalkCount(int count) {
    return 'Caminar: $count';
  }

  @override
  String stepsRunCount(int count) {
    return 'Correr: $count';
  }

  @override
  String stepsStairsCount(int count) {
    return 'Escaleras: $count';
  }

  @override
  String stepsOtherCount(int count) {
    return 'Otro: $count';
  }

  @override
  String gatewayBleConnectedTooltip(String device, int mtu) {
    return 'Bluetooth conectado ($device, MTU: $mtu)';
  }

  @override
  String get gatewayBleScanningTooltip => 'Bluetooth: Buscando...';

  @override
  String get gatewayBleConnectingTooltip => 'Bluetooth: Conectando...';

  @override
  String get gatewayBleDisconnectedTooltip => 'Bluetooth desconectado';

  @override
  String gatewayMqttConnectedTooltip(String region) {
    return 'AWS IoT Core: Conectado (Puerto 443 WSS, $region)';
  }

  @override
  String get gatewayMqttDisconnectedTooltip => 'AWS IoT Core: Desconectado';

  @override
  String gatewayShoeLabel(String deviceId) {
    return 'Zapato $deviceId';
  }

  @override
  String get loginPlatformTagline =>
      'Plataforma de análisis biomecánico y pasarela IoT';

  @override
  String get loginAuthenticating => 'Autenticando...';

  @override
  String get loginContinueWithGoogle => 'Continuar con Google';

  @override
  String get loginContinueWithMicrosoft => 'Continuar con Microsoft / Azure';

  @override
  String get settingsAccountSectionHeader => 'CUENTA Y PERFIL';

  @override
  String get settingsDefaultUserName => 'Usuario';

  @override
  String get settingsSystemInfoHeader => 'INFORMACIÓN DEL SISTEMA';

  @override
  String get settingsMobileAppTitle => 'Aplicación móvil';

  @override
  String get settingsFirmwareTileTitle =>
      'Firmware del zapato conectado (ESP32-S3)';

  @override
  String get settingsGatewaySectionHeader => 'PASARELA Y CONECTIVIDAD';

  @override
  String settingsBleConnectedMtu(int mtu) {
    return 'Conectado (MTU: $mtu)';
  }

  @override
  String get settingsBleScanning => 'Escaneando...';

  @override
  String get settingsBleConnecting => 'Conectando...';

  @override
  String settingsTargetDevice(String deviceName) {
    return 'Dispositivo objetivo: $deviceName';
  }

  @override
  String get settingsRescanBle => 'Volver a escanear';

  @override
  String get settingsCalibrateShoeAttitude => 'Calibrar inclinación del sensor';

  @override
  String get settingsMqttGatewayDesc =>
      'Pasarela WebSockets MQTT SigV4 (Puerto 443)';

  @override
  String get settingsReconnectCloudMqtt => 'Reconectar Cloud MQTT';

  @override
  String get settingsFallSensitivityTitle =>
      'Sensibilidad de detección de caídas';

  @override
  String get settingsFallSensitivitySubtitle =>
      'Ajusta el umbral de confianza para activar las alertas';

  @override
  String get settingsBleSyncedLive => 'Sincronizado en directo con el zapato';

  @override
  String get settingsBleSyncOnNextConnect =>
      'Se sincronizará en la próxima conexión BLE';

  @override
  String get settingsSedentaryAlertTitle => 'Alerta de sedentarismo';

  @override
  String get settingsSedentaryAlertSubtitle =>
      'Vibración discreta del zapato tras un largo periodo de inmovilidad';

  @override
  String get settingsDelayBeforeFirstAlert =>
      'Tiempo antes de la primera alerta';

  @override
  String get settingsRepeatAlertsTitle => 'Repetir alertas';

  @override
  String get settingsRepeatAlertsSubtitle =>
      'Hace vibrar el zapato a intervalos regulares si sigues sentado';

  @override
  String get settingsRepeatCooldownLabel =>
      'Intervalo de repetición (Cooldown / Snooze)';

  @override
  String get settingsActiveSurveillanceTitle => 'Modo de vigilancia activa';

  @override
  String get settingsActiveSurveillanceSubtitle =>
      'Mantiene la conexión activa con la pantalla apagada para grabación y telemetría';

  @override
  String get settingsActiveSurveillanceDisabledSnack =>
      'Modo de vigilancia activa desactivado.';

  @override
  String get settingsActiveSurveillanceAndroidOnly =>
      'Mantener la pasarela BLE/MQTT con la pantalla apagada está reservado actualmente a Android. iOS no admite este modo por restricciones en segundo plano.';

  @override
  String get settingsBatterySmartTitle => 'Gestión inteligente de batería';

  @override
  String get settingsBatterySmartDesc =>
      'Una notificación permanente permanece visible mientras la vigilancia está activa.\nSi el zapato está apagado o fuera de alcance durante más de 5 minutos, el servicio se detiene automáticamente para ahorrar batería.';

  @override
  String get settingsFallDetectionHeader => 'DETECCIÓN DE CAÍDAS';

  @override
  String get settingsInactivityHeader =>
      'RECORDATORIO DE INACTIVIDAD PROLONGADA';

  @override
  String get settingsCalibrationHeader =>
      'CALIBRACIÓN DEL SENSOR (INCLINACIÓN)';

  @override
  String get settingsCalibrationZeroTitle =>
      'Calibración de inclinación (Gravedad cero)';

  @override
  String get settingsCalibrationZeroSubtitle =>
      'Recalibra la horizontalidad y la compensación de inclinación mecánica';

  @override
  String get settingsHealthIntegrationsHeader =>
      'INTEGRACIONES DE SALUD (CONNECTIVITY)';

  @override
  String get healthConnectSubtitleDefault =>
      'Exportar los pasos del zapato a tus aplicaciones de salud (Google Fit, etc.)';

  @override
  String healthConnectSubtitleSynced(String time) {
    return 'Activo • Última sincronización: $time';
  }

  @override
  String get healthConnectDisabledSnack =>
      'Sincronización con Google Health Connect desactivada.';

  @override
  String get healthConnectAndroidOnlySnack =>
      'Google Health Connect solo está disponible en dispositivos Android.';

  @override
  String get healthConnectEnabledSnack =>
      '¡Sincronización con Google Health Connect activada!';

  @override
  String get healthConnectPermissionDeniedSnack =>
      'Permiso denegado por el usuario.';

  @override
  String get healthConnectInstallTitle => 'Se requiere Health Connect';

  @override
  String get healthConnectInstallContent =>
      'Google Health Connect no está instalado en este dispositivo.\n\n¿Deseas abrir Google Play Store para instalarlo y activar la sincronización?';

  @override
  String get healthConnectInstallLater => 'Más tarde';

  @override
  String get healthConnectInstallAction => 'Instalar';

  @override
  String get firmwareUpdateScreenTitle => 'Actualización de firmware OTA';

  @override
  String get firmwareUpToDateTitle => 'Firmware ya actualizado';

  @override
  String firmwareUpToDateMessage(String installed, String cloud) {
    return 'La versión instalada en el zapato ($installed) ya es igual o más reciente que la versión en la nube seleccionada ($cloud).\n\n¿Deseas forzar la descarga y el flasheo de esta versión?';
  }

  @override
  String get firmwareForceDownload => 'Forzar descarga';

  @override
  String firmwareDownloadSuccess(String sizeKb) {
    return 'Binario descargado con éxito ($sizeKb KB). ¡SHA-256 verificado!';
  }

  @override
  String get firmwareSha256Mismatch =>
      'Alerta: El hash SHA-256 calculado no coincide con la huella oficial.';

  @override
  String firmwareDownloadFailed(String error) {
    return 'Error de descarga: $error';
  }

  @override
  String get firmwareNoBleDevice => 'Ningún zapato conectado por BLE.';

  @override
  String get firmwareSelectBinaryPrompt =>
      'Por favor, selecciona o carga un archivo binario.';

  @override
  String get firmwareCorruptedSha256 =>
      'No se puede flashear un binario con una huella SHA-256 corrupta.';

  @override
  String get firmwareLaunchOtaButton => 'Iniciar actualización OTA';

  @override
  String get settingsFirmwareStateConnected => ' (Conectado)';

  @override
  String get settingsFirmwareStateCached => ' (Última versión guardada)';

  @override
  String get settingsFirmwareReadingVersion => 'Leyendo versión...';

  @override
  String get settingsFirmwareUnavailable => 'No disponible (conecta el zapato)';

  @override
  String get settingsEventLogsSubtitle => 'Consultar los eventos recientes';

  @override
  String get dashboardLogoutConfirmMessage =>
      '¿Seguro que deseas cerrar tu sesión de HealthKicks?';

  @override
  String get dashboardLogoutTooltip => 'Cerrar sesión';

  @override
  String get firmwareBinaryCardTitle => 'Archivo Binario de Firmware (.bin)';

  @override
  String get firmwareBinaryCardDesc =>
      'El archivo descargado se verificará mediante huella criptográfica SHA-256 antes del flasheo.';

  @override
  String firmwareBinaryFileMeta(String sizeKb, String version) {
    return '$sizeKb KB · Destino: $version';
  }

  @override
  String firmwareSha256Verified(String hash) {
    return 'SHA-256 verificado: $hash...';
  }

  @override
  String get firmwareSha256Invalid => '¡SHA-256 no válido!';

  @override
  String get firmwareNoFileSelected => 'Ningún archivo seleccionado';

  @override
  String get firmwareDownloadFromCloudLabel =>
      'Descargar desde la Nube (AWS S3) o una URL';

  @override
  String get firmwareDownloadButton => 'Descargar';

  @override
  String get firmwareUnknownDate => 'Desconocida';

  @override
  String get firmwareCloudReleaseTitle => 'Última Versión en la Nube';

  @override
  String get firmwareCheckLatestTooltip => 'Comprobar la última versión';

  @override
  String get firmwareCheckingCloud =>
      'Buscando la última versión en el servidor...';

  @override
  String firmwareCloudUnavailable(String error) {
    return 'Información en la nube no disponible: $error';
  }

  @override
  String firmwareNewVersionAvailable(String version) {
    return '¡Nueva versión disponible ($version)!';
  }

  @override
  String firmwareUpToDateBanner(String version) {
    return 'Tu firmware está actualizado ($version).';
  }

  @override
  String firmwareMetaCloudVersion(String version) {
    return '• Versión en la nube: $version';
  }

  @override
  String firmwareMetaReleaseDate(String date) {
    return '• Fecha de publicación: $date';
  }

  @override
  String firmwareMetaBinarySize(String sizeKb) {
    return '• Tamaño del binario: $sizeKb KB';
  }

  @override
  String firmwareMetaExpectedSha256(String hash) {
    return '• Huella SHA-256 esperada: $hash...';
  }

  @override
  String get calibrationShoeError =>
      'Error de calibración recibido del zapato.';

  @override
  String calibrationCommandFailed(String error) {
    return 'Error al enviar el comando: $error';
  }

  @override
  String get calibrationDialogTitle => 'Calibración de Inclinación';

  @override
  String get calibrationBleDisconnectedWarning =>
      'Zapato no conectado por BLE. Establece la conexión antes de iniciar la calibración.';

  @override
  String get calibrationInstructions =>
      '1. Coloca el zapato sobre una superficie plana y horizontal (suela completamente apoyada).\n\n2. Haz clic en \"Iniciar\". El zapato debe permanecer completamente inmóvil durante 4 segundos.\n\n3. Una doble vibración confirmará el éxito y el guardado en memoria.';

  @override
  String get calibrationMeasuring =>
      'Midiendo la inclinación...\nNo muevas el zapato.';

  @override
  String calibrationRemainingSeconds(String seconds) {
    return '$seconds s restantes';
  }

  @override
  String get calibrationSuccessMessage =>
      '¡Calibración exitosa!\nLa alineación de gravedad ha sido guardada.';

  @override
  String get calibrationFailedFallback => 'Error en la calibración.';

  @override
  String get calibrationStartButton => 'Iniciar';

  @override
  String get calibrationFinishButton => 'Finalizar';

  @override
  String get logExportCopiedSnack => '¡Registros copiados al portapapeles!';

  @override
  String logExportEmailSubject(String deviceId, String date) {
    return 'Registro de eventos HealthKicks - $deviceId - $date';
  }

  @override
  String get logExportEmailFailedSnack =>
      'No se pudo abrir la aplicación de correo. Los registros se han copiado al portapapeles.';

  @override
  String get logExportDialogTitle => 'Exportar Registro';

  @override
  String logExportEventCount(int count) {
    return 'Enviar $count eventos por correo electrónico.';
  }

  @override
  String get logExportRecipientLabel => 'Destinatario (opcional)';

  @override
  String get logExportRecipientHint => 'ej.: support@healthkicks.fr';

  @override
  String get logExportCopyButton => 'Copiar';

  @override
  String get logExportSendButton => 'Enviar';

  @override
  String get studioCaptureSuccessMessage => 'Captura realizada con éxito';

  @override
  String get studioDialogTitle => 'Grabación de Studio';

  @override
  String get studioRecentlyUsed => 'Usados recientemente';

  @override
  String get studioCustomLabelField => 'Etiqueta personalizada';

  @override
  String get studioCustomLabelHint => 'Ej.: saltar_cuerda, sentadilla...';

  @override
  String get studioDurationFixed => 'Duración: 5 segundos';
}
