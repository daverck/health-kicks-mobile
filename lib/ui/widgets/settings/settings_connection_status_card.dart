import 'package:material_ui/material_ui.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../services/ble/ble_connection_manager.dart';

/// Card widget visualizing BLE footwear connection and Cloud MQTT broker status.
class SettingsConnectionStatusCard extends StatelessWidget {
  final BleConnectionStatus bleStatus;
  final bool isBleReady;
  final bool isBleScanning;
  final bool isBleConnecting;
  final String deviceName;
  final int mtu;
  final VoidCallback? onStartBleScan;
  final VoidCallback? onDisconnectBle;
  final VoidCallback? onOpenCalibration;
  final bool isMqttConnected;
  final VoidCallback? onReconnectMqtt;

  const SettingsConnectionStatusCard({
    super.key,
    required this.bleStatus,
    required this.isBleReady,
    required this.isBleScanning,
    required this.isBleConnecting,
    required this.deviceName,
    required this.mtu,
    this.onStartBleScan,
    this.onDisconnectBle,
    this.onOpenCalibration,
    required this.isMqttConnected,
    this.onReconnectMqtt,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = appLocalizationsOf(context);

    final Color bleColor = isBleReady
        ? Colors.green
        : (isBleScanning || isBleConnecting ? Colors.orange : Colors.grey);

    final String bleStatusText = isBleReady
        ? l10n.settingsBleConnectedMtu(mtu)
        : (isBleScanning
            ? l10n.settingsBleScanning
            : (isBleConnecting ? l10n.settingsBleConnecting : l10n.disconnected));

    final Color mqttColor = isMqttConnected ? Colors.green : Colors.grey;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            l10n.settingsGatewaySectionHeader,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
            ),
          ),
        ),

        // Bluetooth BLE Section
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Icon(Icons.bluetooth, color: bleColor, size: 22),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Bluetooth',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: bleColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(shape: BoxShape.circle, color: bleColor),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          bleStatusText,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: bleColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                l10n.settingsTargetDevice(deviceName),
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.refresh, size: 16),
                      label: Text(l10n.settingsRescanBle),
                      onPressed: onStartBleScan,
                    ),
                  ),
                  if (onDisconnectBle != null) ...[
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.tonalIcon(
                        icon: const Icon(Icons.bluetooth_disabled, size: 16),
                        label: Text(l10n.disconnectBle),
                        onPressed: onDisconnectBle,
                      ),
                    ),
                  ],
                ],
              ),
              if (isBleReady && onOpenCalibration != null) ...[
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.straighten, size: 16),
                    label: Text(l10n.settingsCalibrateShoeAttitude),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.primary,
                    ),
                    onPressed: onOpenCalibration,
                  ),
                ),
              ],
            ],
          ),
        ),

        const SizedBox(height: 8),

        // Cloud MQTT Section
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Icon(Icons.cloud, color: mqttColor, size: 22),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Cloud',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: mqttColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(shape: BoxShape.circle, color: mqttColor),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isMqttConnected ? l10n.connected : l10n.disconnected,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: mqttColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                l10n.settingsMqttGatewayDesc,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.sync, size: 16),
                  label: Text(l10n.settingsReconnectCloudMqtt),
                  onPressed: onReconnectMqtt,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
