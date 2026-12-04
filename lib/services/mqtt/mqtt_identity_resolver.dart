import 'dart:math';

import '../auth/auth_service.dart';
import '../auth/iot_credentials_model.dart';
import '../auth/iot_credentials_repository.dart';
import '../auth/token_storage_service.dart';

/// Canonical MQTT topic builders matching `contracts/README.md` & `contracts/fall_alerting.md`.
class MqttTopics {
  const MqttTopics._();

  static String hapticCommands(String deviceId) =>
      'healthkicks/v1/$deviceId/commands/haptic';

  static String studioStartCommands(String deviceId) =>
      'healthkicks/v1/$deviceId/commands/studio/start';

  static String fallAlertStatus(String userId) =>
      'healthkicks/v1/users/$userId/fall-alert/status';

  static String fallAlertEvents(String userId) =>
      'healthkicks/v1/users/$userId/events/fall-alert';

  static String activityDetections(String deviceId) =>
      'healthkicks/v1/$deviceId/events/detection';

  static String rawTelemetry(String deviceId) =>
      'healthkicks/v1/$deviceId/telemetry/raw';

  static String deviceStatus(String deviceId) =>
      'healthkicks/v1/$deviceId/status';

  static String userGatewayStatus(String userId) =>
      'healthkicks/v1/users/$userId/gateway-status';
}

/// Resolves multi-tenant user UUIDs, MQTT client identifiers, and cryptographic session nonces.
class MqttIdentityResolver {
  static final RegExp _uuidRegex = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );

  /// Generates a cryptographically random 8-character hexadecimal nonce for MQTT session scoping.
  static String generateSessionNonce() {
    final rand = Random.secure();
    final bytes = List<int>.generate(4, (_) => rand.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  /// Returns true when [str] is a valid RFC 4122 UUID.
  static bool isUuid(String? str) {
    if (str == null || str.isEmpty) return false;
    return _uuidRegex.hasMatch(str.trim());
  }

  /// Synchronously resolves the best-known user identifier from cached session sources.
  String? resolveEffectiveUserIdSync({
    String? cachedUserId,
    String? configuredUserId,
    AuthUser? Function()? authUserProvider,
    AuthService? authService,
    required IotCredentialsRepository credentialsRepository,
  }) {
    if (cachedUserId != null && cachedUserId.isNotEmpty) {
      return cachedUserId;
    }
    final authUser = authUserProvider?.call() ??
        authService?.currentUser ??
        credentialsRepository.authService?.currentUser;
    if (authUser != null && authUser.uuid.isNotEmpty) {
      return authUser.uuid;
    }
    final credsUser = credentialsRepository.currentCredentials?.userUuid;
    if (credsUser != null && credsUser.isNotEmpty) {
      return credsUser;
    }
    return configuredUserId;
  }

  /// Resolves the authoritative user identifier before establishing an MQTT session.
  /// Returns null if no valid multi-tenant user identity can be determined.
  Future<String?> resolveConnectUserId({
    required IoTCredentials credentials,
    String? configuredUserId,
    AuthUser? Function()? authUserProvider,
    AuthService? authService,
    required IotCredentialsRepository credentialsRepository,
  }) async {
    var resolvedUserId = '';

    final authUser = authUserProvider?.call() ??
        authService?.currentUser ??
        credentialsRepository.authService?.currentUser;

    // 1. Explicit UUID from AuthUser
    if (authUser != null && authUser.uuid.isNotEmpty) {
      resolvedUserId = authUser.uuid;
    }
    // 2. Explicit userUuid from STS credentials
    if (resolvedUserId.isEmpty &&
        credentials.userUuid != null &&
        credentials.userUuid!.isNotEmpty) {
      resolvedUserId = credentials.userUuid!;
    }
    // 3. Passed userId if it is already a UUID
    if (resolvedUserId.isEmpty && isUuid(configuredUserId)) {
      resolvedUserId = configuredUserId!;
    }
    // 4. JWT 'sub' claim from TokenStorageService if it is a UUID
    if (resolvedUserId.isEmpty) {
      try {
        final tokenStorage = credentialsRepository.tokenStorage ?? TokenStorageService();
        final tokenUserId = await tokenStorage.getUserIdFromToken();
        if (isUuid(tokenUserId)) {
          resolvedUserId = tokenUserId!;
        }
      } catch (_) {}
    }
    // 5. Fallback to non-UUID configured userId
    if (resolvedUserId.isEmpty &&
        configuredUserId != null &&
        configuredUserId.isNotEmpty) {
      resolvedUserId = configuredUserId;
    }
    // 6. Fallback to any non-empty JWT 'sub' claim
    if (resolvedUserId.isEmpty) {
      try {
        final tokenStorage = credentialsRepository.tokenStorage ?? TokenStorageService();
        final tokenUserId = await tokenStorage.getUserIdFromToken();
        if (tokenUserId != null && tokenUserId.isNotEmpty) {
          resolvedUserId = tokenUserId;
        }
      } catch (_) {}
    }

    if (resolvedUserId.isEmpty || resolvedUserId == 'unknown') {
      return null;
    }
    return resolvedUserId;
  }

  /// Builds or validates an MQTT client identifier scoped to [resolvedUserId].
  String resolveEffectiveClientId({
    required String configuredClientId,
    required String resolvedUserId,
  }) {
    if (configuredClientId.isNotEmpty &&
        (configuredClientId.startsWith('healthkicks-mobile-$resolvedUserId') ||
            configuredClientId.startsWith('healthkicks-session-$resolvedUserId'))) {
      return configuredClientId;
    }
    return 'healthkicks-mobile-$resolvedUserId-${generateSessionNonce()}';
  }
}
