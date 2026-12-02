import 'package:material_ui/material_ui.dart';

import '../../../core/config/app_config.dart';
import '../../../core/localization/app_localizations.dart';

/// Section displaying application and footwear firmware system information tiles.
class SettingsSystemInfoSection extends StatelessWidget {
  final bool isBleReady;
  final String firmwareSubtitle;
  final VoidCallback onOpenFirmwareUpdateScreen;

  const SettingsSystemInfoSection({
    super.key,
    required this.isBleReady,
    required this.firmwareSubtitle,
    required this.onOpenFirmwareUpdateScreen,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = appLocalizationsOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 32),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            l10n.settingsSystemInfoHeader,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
            ),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.phone_android_outlined),
          title: Text(l10n.settingsMobileAppTitle),
          subtitle: const Text('HealthKicks Mobile v${AppConfig.appVersion} (Gateway BLE-MQTT)'),
        ),
        ListTile(
          leading: Icon(Icons.memory_outlined, color: isBleReady ? Colors.teal : null),
          title: Text(l10n.settingsFirmwareTileTitle),
          subtitle: Text(firmwareSubtitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: onOpenFirmwareUpdateScreen,
        ),
      ],
    );
  }
}

