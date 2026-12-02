import 'package:material_ui/material_ui.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../services/integrations/health_connect_service.dart';

/// Settings widget controlling Google Health Connect synchronization.
class SettingsHealthConnectCard extends StatelessWidget {
  final HealthConnectService healthConnectService;

  const SettingsHealthConnectCard({
    super.key,
    required this.healthConnectService,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = appLocalizationsOf(context);

    return ListenableBuilder(
      listenable: healthConnectService,
      builder: (context, _) {
        final isEnabled = healthConnectService.isEnabled;
        final lastSync = healthConnectService.lastSyncTime;

        String subtitle = l10n.healthConnectSubtitleDefault;
        if (isEnabled && lastSync != null) {
          final timeStr = '${lastSync.toLocal().hour.toString().padLeft(2, '0')}:${lastSync.toLocal().minute.toString().padLeft(2, '0')}';
          subtitle = l10n.healthConnectSubtitleSynced(timeStr);
        }

        return SwitchListTile(
          secondary: Icon(
              Icons.health_and_safety_outlined,
              color: isEnabled ? theme.colorScheme.primary : Colors.grey,
              size: 28,
            ),
            title: const Text(
              'Google Health Connect',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: isEnabled ? theme.colorScheme.primary : theme.textTheme.bodySmall?.color,
              ),
            ),
            value: isEnabled,
            onChanged: (bool value) async {
              if (!value) {
                await healthConnectService.setEnabled(false);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.healthConnectDisabledSnack),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
                return;
              }

              // Checking status before enabling
              final status = await healthConnectService.checkInstallationStatus();
              if (status == HealthConnectInstallationStatus.notInstalled) {
                if (context.mounted) {
                  _showInstallDialog(context);
                }
                return;
              } else if (status == HealthConnectInstallationStatus.unsupportedPlatform) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.healthConnectAndroidOnlySnack),
                      duration: const Duration(seconds: 3),
                    ),
                  );
                }
                return;
              }

              // Request permissions
              final granted = await healthConnectService.requestWritePermissions();
              if (granted) {
                await healthConnectService.setEnabled(true);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.healthConnectEnabledSnack),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              } else {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.healthConnectPermissionDeniedSnack),
                      duration: const Duration(seconds: 3),
                    ),
                  );
                }
              }
            },
          );
        },
    );
  }

  void _showInstallDialog(BuildContext context) {
    final l10n = appLocalizationsOf(context);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.get_app_outlined, color: Colors.teal),
            const SizedBox(width: 8),
            Text(l10n.healthConnectInstallTitle),
          ],
        ),
        content: Text(
          l10n.healthConnectInstallContent,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.healthConnectInstallLater),
          ),
          FilledButton.icon(
            icon: const Icon(Icons.open_in_new, size: 16),
            label: Text(l10n.healthConnectInstallAction),
            onPressed: () async {
              Navigator.of(ctx).pop();
              await healthConnectService.promptInstallHealthConnect();
            },
          ),
        ],
      ),
    );
  }
}
