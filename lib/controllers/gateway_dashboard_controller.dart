import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:material_ui/material_ui.dart';

import '../core/permissions/permission_service.dart';
import '../models/activity_detection_model.dart';
import '../models/firmware_release_model.dart';
import '../models/hitl/hitl_detection_item.dart';
import '../models/log_entry_model.dart';
import '../models/step_data_model.dart';
import '../models/studio_command_model.dart';
import '../models/studio_session_model.dart';
import '../services/audio/studio_audio_feedback_service.dart';
import '../services/auth/auth_service.dart';
import '../services/background_surveillance_service.dart';
import '../services/ble/ble_connection_manager.dart';
import '../services/ble/ble_footwear_client.dart';
import '../services/fall_sensitivity_settings_service.dart';
import '../services/firmware/firmware_service.dart';
import '../services/gateway_coordinator.dart';
import '../services/hitl/hitl_coordinator.dart';
import '../services/inactivity_settings_service.dart';
import '../services/local_storage/step_storage_service.dart';
import '../services/mqtt/mqtt_gateway_service.dart';
import '../services/sms/fall_sms_status_reporter.dart';
import '../services/step_sync_service.dart';
import '../services/studio/studio_api_service.dart';
import '../ui/widgets/studio_session_dialog.dart';
import 'dashboard_ble_coordinator.dart';
import 'dashboard_ble_sync_coordinator.dart';
import 'dashboard_firmware_coordinator.dart';
import 'dashboard_log_store.dart';
import 'dashboard_mqtt_coordinator.dart';
import 'dashboard_odometer_coordinator.dart';
import 'dashboard_studio_coordinator.dart';
import 'fall_alert_controller.dart';

/// Business controller managing the background lifecycle, BLE connection,
/// MQTT synchronization, Fall Alerting, and Studio motion capture routing for the Gateway Dashboard.
class GatewayDashboardController extends ChangeNotifier {
  final String deviceId;
  final String targetDeviceId;
  final AuthService? authService;
  late final DashboardFirmwareCoordinator _firmwareCoordinator;
  late final HitlCoordinator _hitlCoordinator;
  HitlCoordinator get hitlCoordinator => _hitlCoordinator;
  final StudioAudioFeedbackService _audioFeedbackService;
  late final FallAlertController _fallAlertController;
  final bool _ownsFallAlertController;

  final PermissionService _permissionService = PermissionService();
  late final BackgroundSurveillanceService _surveillanceService;
  late final DashboardOdometerCoordinator _odometerCoordinator;
  final InactivitySettingsService _inactivitySettingsService;
  final FallSensitivitySettingsService _fallSensitivitySettingsService;

  late final DashboardBleCoordinator _bleCoordinator;
  late final DashboardBleSyncCoordinator _bleSyncCoordinator;
  late final DashboardStudioCoordinator _studioCoordinator;
  late final DashboardMqttCoordinator _mqttCoordinator;
  late final FallSmsStatusReporter _smsStatusReporter;
  GatewayCoordinator? _coordinator;
  StreamSubscription<StudioSessionModel>? _studioSavedSub;
  StreamSubscription<StudioCommandModel>? _remoteStudioCommandSub;

  bool _isUserSeated = false;
  final List<ActivityDetectionModel> _recentActivities = [];
  final StreamController<ActivityDetectionModel> _activityStreamController = StreamController<ActivityDetectionModel>.broadcast();
  DateTime? _lastInactivityToastTime;
  bool isRecordingDialogVisible = false;
  bool _isSensorCalibrated = false;
  final DashboardLogStore _logStore = DashboardLogStore();
  bool _isDisposed = false;
  bool _isInitialized = false;

  // Callbacks to UI
  void Function(String message, {Color? backgroundColor})? onShowSnackBar;
  VoidCallback? onDismissSnackBar;
  void Function({required String label, required double durationSec})? onShowRecordingDialog;
  VoidCallback? onPermissionDeniedAction;

  GatewayDashboardController({
    this.deviceId = 'HK-2',
    this.targetDeviceId = 'HealthKicks-HK-2',
    this.authService,
    FirmwareService? firmwareService,
    FallAlertController? fallAlertController,
    HitlCoordinator? hitlCoordinator,
    StudioAudioFeedbackService? audioFeedbackService,
    InactivitySettingsService? inactivitySettingsService,
    FallSensitivitySettingsService? fallSensitivitySettingsService,
    DashboardBleCoordinator? bleCoordinator,
    DashboardStudioCoordinator? studioCoordinator,
    DashboardFirmwareCoordinator? firmwareCoordinator,
    DashboardMqttCoordinator? mqttCoordinator,
    this.onShowSnackBar,
    this.onDismissSnackBar,
    this.onShowRecordingDialog,
    this.onPermissionDeniedAction,
  })  : _audioFeedbackService = audioFeedbackService ?? StudioAudioFeedbackService(),
        _inactivitySettingsService = inactivitySettingsService ?? InactivitySettingsService(),
        _fallSensitivitySettingsService = fallSensitivitySettingsService ?? FallSensitivitySettingsService(),
        _ownsFallAlertController = fallAlertController == null {
    _firmwareCoordinator = firmwareCoordinator ??
        DashboardFirmwareCoordinator(
          firmwareService: firmwareService,
          authService: authService,
        );
    _mqttCoordinator = mqttCoordinator ??
        DashboardMqttCoordinator(
          deviceId: deviceId,
          authService: authService,
        );
    _bleCoordinator = bleCoordinator ??
        DashboardBleCoordinator(
          targetDeviceId: targetDeviceId,
          permissionService: _permissionService,
          onLog: (tag, msg, {Color? color}) => addLog(tag, msg, color: color),
          onStateUpdated: () {
            if (!_isDisposed) notifyListeners();
          },
          onStatusChanged: (status, device) {
            _surveillanceService.onBleStatusChanged(
              status,
              deviceName: device?.platformName ?? targetDeviceId,
            );
          },
          onDeviceReady: (device) => unawaited(onBleDeviceReady(device)),
          onDeviceDisconnected: () {
            unawaited(_bleSyncCoordinator.cancelSubscriptions());
            setSensorCalibrated(false);
            _studioSavedSub?.cancel();
            if (_coordinator != null) {
              _coordinator?.stopRouting();
              _coordinator = null;
            } else {
              _mqttCoordinator.publishGatewayStatus(online: false);
            }
            if (_bleCoordinator.status == BleConnectionStatus.disconnected) {
              _odometerCoordinator.flushSteps();
            }
          },
        );
    _studioCoordinator = studioCoordinator ??
        DashboardStudioCoordinator(
          deviceId: deviceId,
          authService: authService,
          onLog: (tag, msg, {Color? color}) => addLog(tag, msg, color: color),
          onStateUpdated: () {
            if (!_isDisposed) notifyListeners();
          },
          onEnsureMqttConnected: () async {
            if (_mqttCoordinator.mqttService == null) {
              addLog('STUDIO', 'Initialisation et connexion au service MQTT AWS IoT...', color: Colors.indigo);
              await connectMqtt();
            } else if (!_mqttCoordinator.mqttService!.isConnected) {
              addLog('STUDIO', 'Reconnexion au service MQTT AWS IoT...', color: Colors.indigo);
              await _mqttCoordinator.mqttService!.connect();
            }
          },
          getCoordinator: () => _coordinator,
          onSetupCoordinator: _setupCoordinator,
          getBleClient: () => _bleCoordinator.bleClient,
          getBleStatus: () => _bleCoordinator.status,
          getIsSensorCalibrated: () => _isSensorCalibrated,
        );
    _hitlCoordinator = hitlCoordinator ??
        HitlCoordinator(
          mqttService: _mqttCoordinator.mqttService,
          studioApiService: _studioCoordinator.studioApiService,
          onLog: (msg, {bool isError = false}) {
            addLog('HITL', msg, color: isError ? Colors.red : Colors.teal);
          },
        );
    _hitlCoordinator.addListener(notifyListeners);
    _smsStatusReporter = FallSmsStatusReporter(
      authService: authService,
      onLog: (tag, msg, {Color? color}) => addLog(tag, msg, color: color),
    );
    _bleSyncCoordinator = DashboardBleSyncCoordinator(
      bleCoordinator: _bleCoordinator,
      firmwareCoordinator: _firmwareCoordinator,
      mqttCoordinator: _mqttCoordinator,
      getOdometerCoordinator: () => _odometerCoordinator,
      hitlCoordinator: _hitlCoordinator,
      inactivitySettingsService: _inactivitySettingsService,
      fallSensitivitySettingsService: _fallSensitivitySettingsService,
      onLog: addLog,
      onStateUpdated: () {
        if (!_isDisposed) notifyListeners();
      },
      onSensorCalibratedChanged: setSensorCalibrated,
      onActivityDetected: handleActivityDetection,
      onSetupGatewayCoordinator: _setupCoordinator,
      getGatewayCoordinator: () => _coordinator,
      isRecordingDialogVisible: () => isRecordingDialogVisible,
      getOnShowRecordingDialog: () => onShowRecordingDialog,
      getOnShowSnackBar: () => onShowSnackBar,
    );
    _fallAlertController = fallAlertController ??
        FallAlertController(
          deviceId: deviceId,
          isMqttConnectedGetter: () => _mqttCoordinator.isMqttConnected || (_mqttCoordinator.mqttService?.isConnected ?? false),
          onLog: (tag, msg, {bool isError = false}) {
            addLog(tag, msg, color: isError ? Colors.red : Colors.deepOrange);
          },
          onSmsStatusReported: (notificationId, sent, errorMessage) async {
            await _smsStatusReporter.reportStatus(notificationId, sent, errorMessage);
          },
        );
    _fallAlertController.addListener(_onFallAlertUpdated);
  }

  // Getters
  FallAlertController get fallAlertController => _fallAlertController;
  DashboardBleCoordinator get bleCoordinator => _bleCoordinator;
  BleConnectionStatus get bleStatus => _bleCoordinator.status;
  Stream<BleConnectionStatus>? get bleStatusStream => _bleCoordinator.statusStream;
  BluetoothDevice? get connectedDevice => _bleCoordinator.connectedDevice;
  int get mtu => _bleCoordinator.mtu;
  bool get isMqttConnected => _mqttCoordinator.isMqttConnected;
  ValueNotifier<bool> get mqttConnectedNotifier => _mqttCoordinator.mqttConnectedNotifier;
  DashboardMqttCoordinator get mqttCoordinator => _mqttCoordinator;
  MqttGatewayService? get mqttService => _mqttCoordinator.mqttService;
  BleConnectionManager? get bleManager => _bleCoordinator.bleManager;
  BleFootwearClient? get bleClient => _bleCoordinator.bleClient;
  ValueNotifier<BleFootwearClient?> get bleClientNotifier => _bleCoordinator.bleClientNotifier;
  StepDataModel? get latestStepData => _odometerCoordinator.latestStepData;
  List<ActivityDetectionModel> get recentActivities => List.unmodifiable(_recentActivities);
  Stream<ActivityDetectionModel> get activityStream => _activityStreamController.stream;
  List<LogEntry> get logs => _logStore.entries;
  DashboardStudioCoordinator get studioCoordinator => _studioCoordinator;
  String get lastStudioActivityKey => _studioCoordinator.lastStudioActivityKey;
  String get lastStudioCustomLabel => _studioCoordinator.lastStudioCustomLabel;
  bool get isSensorCalibrated => _isSensorCalibrated;
  bool get isBleConnected =>
      _bleCoordinator.bleClient != null &&
      (_bleCoordinator.status == BleConnectionStatus.ready ||
          _bleCoordinator.status == BleConnectionStatus.connected);

  void setSensorCalibrated(bool calibrated) {
    if (_isSensorCalibrated != calibrated) {
      _isSensorCalibrated = calibrated;
      notifyListeners();
    }
  }


  @visibleForTesting
  void handleActivityDetection(ActivityDetectionModel detection) {
    if (detection.activityCategory != ActivityCategory.other) {
      _isUserSeated = detection.isSeated;
    }

    final isMovementActive = !detection.isSedentary && detection.eventType != 'inactivity_alert';
    if (isMovementActive) {
      // Automatically cancel any active inactivity alert / toast
      onDismissSnackBar?.call();
    }

    if (detection.eventType == 'inactivity_alert') {
      _handleInactivityAlert(detection);
      return;
    }

    _recordRecentActivity(detection);

    addLog(
      'ACTIVITY',
      '${detection.eventType.toUpperCase()} (${detection.confidencePercent}%) | Chute=${detection.isFall} | Haptique=${detection.isHapticTriggered}',
    );

    if (_hitlCoordinator.isHitlActive) {
      _hitlCoordinator.registerDetection(detection);
      unawaited(HapticFeedback.mediumImpact());
      unawaited(_audioFeedbackService.playCountdownBeep());
    }

    unawaited(_fallAlertController.onActivityDetected(
      detection,
      overrideDeviceId: deviceId,
    ));
  }

  void _handleInactivityAlert(ActivityDetectionModel detection) {
    final now = DateTime.now();
    if (_lastInactivityToastTime == null ||
        now.difference(_lastInactivityToastTime!).inSeconds >= 30) {
      _lastInactivityToastTime = now;
      onShowSnackBar?.call(
        _inactivitySettingsService.inactivityAlertMessage(isSeated: _isUserSeated),
        backgroundColor: Colors.deepOrange.shade700,
      );
    }
  }

  void _recordRecentActivity(ActivityDetectionModel detection) {
    _recentActivities.insert(0, detection);
    if (_recentActivities.length > 20) {
      _recentActivities.removeLast();
    }
    notifyListeners();
    _activityStreamController.add(detection);
  }

  GatewayCoordinator? get coordinator => _coordinator;
  FirmwareService get firmwareService => _firmwareCoordinator.firmwareService;
  DashboardFirmwareCoordinator get firmwareCoordinator => _firmwareCoordinator;
  FirmwareReleaseModel? get latestFirmwareRelease => _firmwareCoordinator.latestFirmwareRelease;
  String? get installedFirmwareVersion => _firmwareCoordinator.installedFirmwareVersion;
  DateTime? get installedFirmwareDate => _firmwareCoordinator.installedFirmwareDate;
  StepStorageService get stepStorageService => _odometerCoordinator.storageService;
  StepSyncService get stepSyncService => _odometerCoordinator.syncService;
  DashboardOdometerCoordinator get odometerCoordinator => _odometerCoordinator;
  InactivitySettingsService get inactivitySettingsService => _inactivitySettingsService;
  FallSensitivitySettingsService get fallSensitivitySettingsService => _fallSensitivitySettingsService;
  BackgroundSurveillanceService get surveillanceService => _surveillanceService;

  void _onFallAlertUpdated() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  void initialize() {
    if (_isInitialized || _isDisposed) return;
    _isInitialized = true;
    unawaited(checkForFirmwareUpdate());

    _surveillanceService = BackgroundSurveillanceService(
      onLog: (tag, msg, {bool isError = false}) {
        addLog(tag, msg, color: isError ? Colors.red : Colors.cyan);
      },
    );
    _surveillanceService.initialize();

    unawaited(_inactivitySettingsService.loadSettings());
    unawaited(_fallSensitivitySettingsService.loadSettings());

    _odometerCoordinator = DashboardOdometerCoordinator(
      deviceId: deviceId,
      authService: authService,
      onLog: (tag, msg, {Color? color}) => addLog(tag, msg, color: color),
      onStepDataUpdated: () {
        if (!_isDisposed) notifyListeners();
      },
    );
    _odometerCoordinator.initialize();
    unawaited(_studioCoordinator.loadLastStudioActivity());

    _bleCoordinator.ensureBleManager();
    _initGateway();
  }

  Future<void> checkForFirmwareUpdate() async {
    await _firmwareCoordinator.checkForFirmwareUpdate(
      addLog: addLog,
      onShowSnackBar: onShowSnackBar,
    );
  }

  void setForegroundState(bool isForeground) {
    _odometerCoordinator.setForegroundState(isForeground);
  }

  void flushSteps() {
    _odometerCoordinator.flushSteps();
  }

  Future<void> _initGateway() async {
    addLog('INIT', 'Démarrage de la passerelle HealthKicks...');
    _bleCoordinator.ensureBleManager();
    unawaited(connectMqtt());
    unawaited(_fallAlertController.requestSmsPermission());

    try {
      final perms = await _permissionService.requestDetailedBlePermissions(
        onLog: (msg) => addLog('PERM', msg),
      );
      addLog(
        'PERM',
        perms.isGranted ? 'Permissions BLE accordées (${perms.details}).' : 'Permissions BLE incomplètes (${perms.details}).',
        color: perms.isGranted ? Colors.green : Colors.orange,
      );

      if (perms.isGranted) {
        await startBleScan(fromButton: false);
      } else if (perms.isPermanentlyDenied) {
        onPermissionDeniedAction?.call();
      }
    } catch (e) {
      addLog('PERM', 'Vérification des permissions : $e', color: Colors.orange);
      await startBleScan(fromButton: false);
    }
  }

  Future<void> startBleScan({bool fromButton = false}) async {
    if (_coordinator != null) {
      _coordinator?.stopRouting(notifyOffline: true);
      _coordinator = null;
    } else {
      _mqttCoordinator.publishDeviceStatus(online: false);
    }
    await _bleCoordinator.startAutoConnect(fromButton: fromButton);
  }

  Future<void> connectMqtt() async {
    await _mqttCoordinator.connectMqtt(
      addLog: addLog,
      onMqttStateChanged: (connected) {
        _fallAlertController.setMqttConnected(connected);
        if (!_isDisposed) notifyListeners();
      },
      onConnectionRestored: () async {
        if (authService?.currentUser == null && authService != null) {
          unawaited(authService!.refreshCurrentUser().then((refreshed) {
            if (!refreshed && !_isDisposed) {
              addLog(
                'AUTH',
                'Impossible de recharger le profil utilisateur après la reconnexion cloud.',
                color: Colors.orange,
              );
            }
          }));
        }

        if (isBleConnected) {
          addLog('GATEWAY', 'Reconnexion MQTT : re-synchronisation du statut BLE online...', color: Colors.green);
          _coordinator?.publishBleStatus(online: true);
        }
      },
      isBleConnectedGetter: () => isBleConnected,
      onBleOnlineSync: () async {
        if (_coordinator == null) {
          _setupCoordinator();
        } else {
          addLog('GATEWAY', 'MQTT connecté : synchronisation immédiate de la présence BLE online...', color: Colors.green);
          await _coordinator!.publishBleStatus(online: true);
        }
      },
    );
    _fallAlertController.attachMqttService(_mqttCoordinator.mqttService);
  }

  void _setupCoordinator() {
    final client = _bleCoordinator.bleClient;
    final mqtt = _mqttCoordinator.mqttService;
    if (client == null || mqtt == null) return;

    _coordinator?.stopRouting(notifyOffline: false);
    _studioSavedSub?.cancel();
    _remoteStudioCommandSub?.cancel();

    _hitlCoordinator.updateServices(
      mqttService: mqtt,
      studioApiService: _studioCoordinator.studioApiService,
    );

    _coordinator = GatewayCoordinator(
      bleClient: client,
      mqttService: mqtt,
      studioApiService: _studioCoordinator.studioApiService,
      deviceId: deviceId,
      onLog: (msg, {bool isError = false}) {
        addLog('GATEWAY', msg, color: isError ? Colors.red : Colors.green);
      },
    );

    _studioSavedSub = _coordinator!.studioSessionSavedStream.listen((savedSession) {
      final shortId = savedSession.sessionId.length > 8 ? savedSession.sessionId.substring(0, 8) : savedSession.sessionId;
      addLog(
        'STUDIO',
        'Session Studio $shortId synchronisée (${savedSession.readings.length} trames)',
        color: const Color(0xFF0F766E),
      );
    });

    _remoteStudioCommandSub = _coordinator!.remoteStudioCommandStream.listen((command) {
      if (!isRecordingDialogVisible) {
        onShowRecordingDialog?.call(
          label: command.label,
          durationSec: command.durationSec,
        );
      }
    });

    _coordinator!.startRouting();
    addLog('GATEWAY', 'Routage bidirectionnel BLE <-> MQTT + Sync REST activé.', color: Colors.green);
  }

  Future<void> onBleDeviceReady(BluetoothDevice device) =>
      _bleSyncCoordinator.onDeviceReady(device);

  Future<void> sendTestHapticCommand() =>
      _bleSyncCoordinator.sendTestHapticCommand();

  Future<void> loadLastStudioActivity() => _studioCoordinator.loadLastStudioActivity();

  void rememberStudioActivity({
    required String activityKey,
    required String customLabel,
  }) => _studioCoordinator.rememberStudioActivity(
    activityKey: activityKey,
    customLabel: customLabel,
  );

  Future<StudioDatasetStats?> fetchStudioStats() => _studioCoordinator.fetchStudioStats();

  Future<bool> triggerStudioSession({
    required String label,
    required double durationSec,
  }) => _studioCoordinator.triggerStudioSession(
    label: label,
    durationSec: durationSec,
  );

  Future<void> setHitlActive(bool active) async {
    final activeClient = _bleCoordinator.bleClientNotifier.value ?? _bleCoordinator.bleClient;
    if (active) {
      _recentActivities.clear();
    }
    await _hitlCoordinator.setHitlActive(active, bleClient: activeClient);
    notifyListeners();
  }

  void clearRecentActivities() {
    _recentActivities.clear();
    notifyListeners();
  }

  Future<bool> confirmHitlItem(HitlDetectionItem item) async {
    return _hitlCoordinator.confirmAndPublish(item, deviceId: deviceId);
  }

  Future<void> calibrateSensor() async {
    final activeCalib = await _bleSyncCoordinator.calibrateSensor();
    if (activeCalib != null) {
      _recentActivities.insert(0, activeCalib);
      if (_recentActivities.length > 20) {
        _recentActivities.removeLast();
      }
      notifyListeners();
      _activityStreamController.add(activeCalib);
    }
  }

  void addLog(String tag, String message, {Color? color}) {
    if (_isDisposed) return;
    _logStore.add(tag, message, color: color);
    notifyListeners();
  }

  void clearLogs() {
    _logStore.clear();
    notifyListeners();
  }

  Future<void> flushImmediateSync() async {
    await _odometerCoordinator.syncService.flushImmediateSync(deviceId: deviceId);
  }

  Future<void> disconnectBle() async {
    await _bleCoordinator.disconnect();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _fallAlertController.removeListener(_onFallAlertUpdated);
    if (_ownsFallAlertController) {
      _fallAlertController.dispose();
    }
    _activityStreamController.close();
    _bleSyncCoordinator.dispose();
    _bleCoordinator.dispose();
    _firmwareCoordinator.dispose();
    if (_isInitialized) {
      _inactivitySettingsService.dispose();
      _odometerCoordinator.dispose();
      _surveillanceService.dispose();
    }
    setSensorCalibrated(false);
    _studioSavedSub?.cancel();
    _remoteStudioCommandSub?.cancel();
    _coordinator?.stopRouting();
    _mqttCoordinator.dispose();
    super.dispose();
  }
}
