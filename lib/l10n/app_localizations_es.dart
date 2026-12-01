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
}
