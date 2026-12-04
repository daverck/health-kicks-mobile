import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

import '../../core/config/app_config.dart';
import '../../core/config/network_config.dart';
import '../api/api_headers.dart';
import '../auth/auth_service.dart';

typedef SmsStatusLogCallback = void Function(
  String tag,
  String message, {
  Color? color,
});

/// Reports native Android SMS delivery outcomes to the backend REST API
/// (`POST /api/v1/fall-alerts/sms-status`).
class FallSmsStatusReporter {
  final AuthService? authService;
  final http.Client? httpClient;
  final SmsStatusLogCallback? onLog;
  final Duration timeout;

  FallSmsStatusReporter({
    this.authService,
    this.httpClient,
    this.onLog,
    this.timeout = NetworkConfig.apiDefaultTimeout,
  });

  /// Sends the SMS delivery outcome for [notificationId] and returns `true` on HTTP 200.
  Future<bool> reportStatus(
    int notificationId,
    bool sent,
    String? errorMessage,
  ) async {
    try {
      final token = await authService?.getValidAccessToken();
      final baseUrl = authService?.backendBaseUrl ?? AppConfig.backendBaseUrl;
      final uri = Uri.parse('$baseUrl/api/v1/fall-alerts/sms-status');
      final headers = buildApiHeaders(
        token,
        method: 'POST',
        path: '/api/v1/fall-alerts/sms-status',
      );
      final body = jsonEncode({
        'notification_id': notificationId,
        'sms_status': sent ? 'SENT' : 'FAILED',
        'error_message': errorMessage,
        'sent_at': DateTime.now().toUtc().millisecondsSinceEpoch,
      });

      final client = httpClient;
      final response = client != null
          ? await client.post(uri, headers: headers, body: body).timeout(timeout)
          : await http.post(uri, headers: headers, body: body).timeout(timeout);

      if (response.statusCode == 200) {
        onLog?.call(
          'FALL_ALERT',
          'Statut SMS notif #$notificationId synchronisé avec succès via API REST direct.',
        );
        return true;
      }

      onLog?.call(
        'FALL_ALERT',
        'Réponse API ($baseUrl/api/v1/fall-alerts/sms-status) code ${response.statusCode} pour statut SMS notif #$notificationId',
        color: Colors.orange,
      );
      return false;
    } catch (e) {
      onLog?.call(
        'FALL_ALERT',
        'Erreur synchronisation API REST statut SMS : $e',
        color: Colors.orange,
      );
      return false;
    }
  }
}
