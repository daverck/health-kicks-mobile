import 'package:material_ui/material_ui.dart';
import '../../core/localization/app_localizations.dart';
import '../../services/auth/auth_service.dart';

/// HealthKicks user authentication screen via SSO (Google / Microsoft Azure).
class LoginScreen extends StatefulWidget {
  final AuthService authService;
  final VoidCallback onLoginSuccess;

  const LoginScreen({
    super.key,
    required this.authService,
    required this.onLoginSuccess,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;

  Future<void> _handleSsoLogin(Future<bool> Function() ssoAction, String providerName) async {
    setState(() {
      _isLoading = true;
    });

    final success = await ssoAction();

    if (!mounted) return;

    setState(() {
      _isLoading = false;
    });

    if (!success && widget.authService.lastError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.authService.lastError!),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = appLocalizationsOf(context);
    final primaryColor = theme.colorScheme.primary;
    final isServiceLoading = widget.authService.state == AuthState.loading || _isLoading;
    final errorMessage = widget.authService.lastError;

    return Scaffold(
      appBar: AppBar(
        title: const Text('HealthKicks Auth'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Logo & Title
                  Icon(
                    Icons.monitor_heart,
                    size: 72,
                    color: primaryColor,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'HealthKicks',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.loginPlatformTagline,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Potential error message
                  if (errorMessage != null) ...[
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red.shade300),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline, color: Colors.red, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              errorMessage,
                              style: TextStyle(color: Colors.red.shade900, fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Active loading indicator
                  if (isServiceLoading) ...[
                    Center(
                      child: Column(
                        children: [
                          const CircularProgressIndicator(strokeWidth: 3),
                          const SizedBox(height: 16),
                          Text(
                            l10n.loginAuthenticating,
                            style: const TextStyle(fontSize: 13, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // SSO Authentication buttons
                  OutlinedButton.icon(
                    icon: const Icon(Icons.g_mobiledata, size: 28),
                    label: Text(
                      l10n.loginContinueWithGoogle,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: isServiceLoading
                        ? null
                        : () => _handleSsoLogin(
                              () => widget.authService.signInWithGoogle(),
                              'Google',
                            ),
                  ),
                  const SizedBox(height: 14),

                  OutlinedButton.icon(
                    icon: const Icon(Icons.window, size: 20),
                    label: Text(
                      l10n.loginContinueWithMicrosoft,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: isServiceLoading
                        ? null
                        : () => _handleSsoLogin(
                              () => widget.authService.signInWithAzure(),
                              'Microsoft Azure',
                            ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


