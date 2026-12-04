import 'package:material_ui/material_ui.dart';
import '../../../core/localization/app_localizations.dart';

/// Top app bar for the HealthKicks gateway dashboard with quick navigation actions.
class DashboardAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onOpenSettings;
  final VoidCallback? onLogout;

  const DashboardAppBar({
    super.key,
    required this.onOpenSettings,
    this.onLogout,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  void _showLogoutDialog(BuildContext context) {
    if (onLogout == null) return;
    final l10n = appLocalizationsOf(context);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.logout),
        content: Text(l10n.dashboardLogoutConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              onLogout!();
            },
            child: Text(l10n.logout),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = appLocalizationsOf(context);
    return AppBar(
      title: const Text('HealthKicks'),
      actions: [
        IconButton(
          icon: const Icon(Icons.settings_outlined),
          tooltip: l10n.settingsTitle,
          onPressed: onOpenSettings,
        ),
        if (onLogout != null)
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: l10n.dashboardLogoutTooltip,
            onPressed: () => _showLogoutDialog(context),
          ),
      ],
    );
  }
}
