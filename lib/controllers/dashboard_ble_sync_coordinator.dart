import 'dart:async';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:material_ui/material_ui.dart';

import '../models/activity_detection_model.dart';
import '../models/haptic_command_model.dart';
import '../models/step_data_model.dart';
import '../services/ble/ble_connection_manager.dart';
import '../services/ble/ble_footwear_client.dart';
import '../services/ble/burst_reassembler.dart';
import '../services/fall_sensitivity_settings_service.dart';
import '../services/gateway_coordinator.dart';
import '../services/hitl/hitl_coordinator.dart';
import '../services/inactivity_settings_service.dart';
import 'dashboard_ble_coordinator.dart';
import 'dashboard_firmware_coordinator.dart';
import 'dashboard_mqtt_coordinator.dart';
import 'dashboard_odometer_coordinator.dart';

typedef DashboardLogCallback = void Function(
  String tag,
  String message, {
  Color? color,
});

/// Coordinates BLE GATT session setup, tracked device stream subscriptions,
/// post-connect settings/odometer synchronization, and direct footwear commands.
class DashboardBleSyncCoordinator {
  final DashboardBleCoordinator bleCoordinator;
  final DashboardFirmwareCoordinator firmwareCoordinator;
  final DashboardMqttCoordinator mqttCoordinator;
  final DashboardOdometerCoordinator Function() getOdometerCoordinator;
  final HitlCoordinator hitlCoordinator;
  final InactivitySettingsService inactivitySettingsService;
  final FallSensitivitySettingsService fallSensitivitySettingsService;

  final DashboardLogCallback onLog;
  final VoidCallback onStateUpdated;
  final ValueChanged<bool> onSensorCalibratedChanged;
  final ValueChanged<ActivityDetectionModel> onActivityDetected;
  final VoidCallback onSetupGatewayCoordinator;
  final GatewayCoordinator? Function() getGatewayCoordinator;
  final bool Function() isRecordingDialogVisible;
  final void Function({required String label, required double durationSec})?
      Function() getOnShowRecordingDialog;
  final void Function(String message, {Color? backgroundColor})? Function()
      getOnShowSnackBar;

  bool _isInitializingBleClient = false;
  StreamSubscription<ActivityDetectionModel>? _activitySub;
  StreamSubscription<String>? _studioStatusSub;
  StreamSubscription<BurstReassemblyResult>? _burstResultSub;
  StreamSubscription<StepDataModel>? _stepDataSub;
  StreamSubscription<dynamic>? _activityBoutsSub;

  DashboardBleSyncCoordinator({
    required this.bleCoordinator,
    required this.firmwareCoordinator,
    required this.mqttCoordinator,
    required this.getOdometerCoordinator,
    required this.hitlCoordinator,
    required this.inactivitySettingsService,
    required this.fallSensitivitySettingsService,
    required this.onLog,
    required this.onStateUpdated,
    required this.onSensorCalibratedChanged,
    required this.onActivityDetected,
    required this.onSetupGatewayCoordinator,
    required this.getGatewayCoordinator,
    required this.isRecordingDialogVisible,
    required this.getOnShowRecordingDialog,
    required this.getOnShowSnackBar,
  });

  /// Initializes GATT services for a connected footwear [device], subscribes
  /// to all telemetry streams with tracked handles, and runs post-connect syncs.
  Future<void> onDeviceReady(BluetoothDevice device) async {
    if (_isInitializingBleClient) return;
    final currentClient = bleCoordinator.bleClient;
    if (currentClient != null &&
        currentClient.device.remoteId == device.remoteId &&
        currentClient.isReady) {
      return;
    }
    _isInitializingBleClient = true;

    onLog(
      'BLE',
      'Appareil connecté : ${device.platformName} (MTU: ${bleCoordinator.mtu} octets)',
    );

    try {
      onSensorCalibratedChanged(false);
      await cancelSubscriptions();

      final newClient = BleFootwearClient(
        device: device,
        onLog: (msg, {bool isError = false}) {
          onLog('BLE', msg, color: isError ? Colors.red : Colors.blueGrey);
        },
      );
      onLog('BLE', 'Découverte des services GATT en cours...');
      await newClient.initializeServices();
      bleCoordinator.bleClient = newClient;
      onStateUpdated();

      onLog(
        'BLE',
        'Souscription active : Activity (0002), Studio Control (0004), Burst (0005) | Haptique (0003) ${newClient.hasHaptic ? "prêt" : "non trouvé"}',
      );

      firmwareCoordinator.syncConnectedDeviceFirmware(
        device: device,
        client: newClient,
        addLog: onLog,
        onShowSnackBar: getOnShowSnackBar(),
      );

      _attachClientStreams(newClient);
      _runPostConnectSync(newClient);
    } catch (e) {
      onLog('BLE', 'Erreur initialisation client footwear : $e', color: Colors.red);
      bleCoordinator.bleClient = null;
    } finally {
      _isInitializingBleClient = false;
    }
  }

  void _attachClientStreams(BleFootwearClient client) {
    _activitySub = client.activityStream.listen(onActivityDetected);

    _studioStatusSub = client.studioStatusStream.listen((statusMsg) {
      onLog('STUDIO', 'Signal d\'état : $statusMsg');
      if (statusMsg.contains('CALIBRATION_OK')) {
        onSensorCalibratedChanged(true);
      } else if (statusMsg.contains('CALIBRATION_ERROR')) {
        onSensorCalibratedChanged(false);
      }
      if ((statusMsg.startsWith('COUNTDOWN') || statusMsg.startsWith('RECORDING')) &&
          !isRecordingDialogVisible()) {
        final coordinator = getGatewayCoordinator();
        double dur = coordinator?.currentStudioDurationSec ?? 5.0;
        if (statusMsg.startsWith('RECORDING')) {
          final parts = statusMsg.split(' ');
          if (parts.length >= 2) {
            dur = double.tryParse(parts[1]) ?? dur;
          }
        }
        getOnShowRecordingDialog()?.call(
          label: coordinator?.currentStudioLabel ??
              (coordinator?.isStudioRecordingActive == true ? 'Activité' : 'Studio'),
          durationSec: dur,
        );
      }
    });

    _burstResultSub = client.burstResultStream.listen((result) {
      onLog(
        'BURST',
        'Réassemblage : ${result.framesRecovered}/${result.totalAnnounced} trames | CRC32 validé : ${result.isCrcValid}',
        color: result.isSuccess ? Colors.green : Colors.red,
      );
      if (hitlCoordinator.isHitlActive) {
        hitlCoordinator.attachBurstReadings(result.readings);
      }
    });

    _stepDataSub = client.stepDataStream.listen(
      (stepData) => getOdometerCoordinator().handleOdometerReading(stepData),
    );

    _activityBoutsSub = client.activityBoutsStream.listen((event) {
      getOdometerCoordinator().handleActivityBouts(
        sessionStartTime: event.sessionStartTime,
        bouts: event.bouts,
      );
    });
  }

  void _runPostConnectSync(BleFootwearClient client) {
    // Request offline activity bouts for accurate hourly step ventilation
    try {
      unawaited(client.requestActivityBouts());
    } catch (e) {
      onLog('BLE', 'Erreur requête activity bouts : $e', color: Colors.orange);
    }

    try {
      unawaited(inactivitySettingsService.syncToBle(client));
    } catch (e) {
      onLog('BLE', 'Erreur sync paramètres inactivité : $e', color: Colors.orange);
    }

    try {
      unawaited(fallSensitivitySettingsService.syncToBle(client));
    } catch (e) {
      onLog('BLE', 'Erreur sync seuil confiance chute : $e', color: Colors.orange);
    }

    try {
      getOdometerCoordinator().flushSteps();
    } catch (e) {
      onLog('SYNC', 'Erreur synchronisation pas cloud : $e', color: Colors.orange);
    }

    try {
      if (mqttCoordinator.mqttService != null) {
        onSetupGatewayCoordinator();
      }
    } catch (e) {
      onLog('GATEWAY', 'Erreur initialisation coordinateur MQTT : $e', color: Colors.orange);
    }
  }

  /// Sends a single manual haptic test pulse over GATT characteristic `0003`.
  Future<void> sendTestHapticCommand() async {
    final client = bleCoordinator.bleClient;
    final isConnected = client != null &&
        (bleCoordinator.status == BleConnectionStatus.ready ||
            bleCoordinator.status == BleConnectionStatus.connected) &&
        client.hasHaptic;

    if (!isConnected) {
      onLog(
        'HAPTIC',
        'Chaussure non connectée : impossible d\'émettre la commande.',
        color: Colors.red,
      );
      return;
    }

    const command = HapticCommandModel(
      commandId: 'manual-test-vib',
      patternId: 0,
      intensity: 200,
      durationMs: 400,
    );

    try {
      onLog(
        'HAPTIC',
        'Écriture sur 0003 (Intensité: ${command.intensity}, Durée: ${command.durationMs} ms)...',
      );
      await client.sendHapticCommand(command);
      onLog(
        'HAPTIC',
        'Écriture sur 0003 validée avec succès (GATT write OK).',
        color: Colors.green,
      );
    } catch (e) {
      onLog('HAPTIC', 'Échec écriture sur 0003 : $e', color: Colors.red);
    }
  }

  /// Sends the zero-gravity calibration command and returns a synthetic calibration
  /// activity event when a BLE client is connected, or `null` otherwise.
  Future<ActivityDetectionModel?> calibrateSensor() async {
    final activeClient =
        bleCoordinator.bleClientNotifier.value ?? bleCoordinator.bleClient;
    if (activeClient == null) return null;

    onLog('CONFIG', 'Envoi ordre de calibration d\'assiette (CALIBRATE)...');
    await activeClient.sendCalibrateZeroCommand();
    return ActivityDetectionModel(
      stateCode: 0xFD,
      eventType: 'calibration',
      confidencePercent: 100,
      timestampEpochSec: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      isFall: false,
      isHapticTriggered: false,
    );
  }

  /// Cancels all tracked BLE stream subscriptions.
  Future<void> cancelSubscriptions() async {
    await _activitySub?.cancel();
    _activitySub = null;
    await _studioStatusSub?.cancel();
    _studioStatusSub = null;
    await _burstResultSub?.cancel();
    _burstResultSub = null;
    await _stepDataSub?.cancel();
    _stepDataSub = null;
    await _activityBoutsSub?.cancel();
    _activityBoutsSub = null;
  }

  /// Releases all tracked subscriptions on teardown.
  void dispose() {
    unawaited(cancelSubscriptions());
  }
}
