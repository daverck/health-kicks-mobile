/// Centralized operational network, MQTT, sync, and BLE/OTA reconnect timing
/// configuration for the HealthKicks Mobile Edge Gateway.
class NetworkConfig {
  const NetworkConfig._();

  // --- REST API HTTP Timeouts ---
  static const Duration apiDefaultTimeout = Duration(seconds: 10);
  static const Duration apiSyncTimeout = Duration(seconds: 12);

  // --- AWS IoT Core MQTT ---
  static const int mqttKeepAliveSeconds = 30;
  static const int mqttMaxReconnectDelaySeconds = 30;

  // --- Offline Outbox & Step Sync ---
  static const Duration outboxBaseBackoff = Duration(seconds: 2);
  static const Duration outboxMaxBackoff = Duration(minutes: 5);
  static const Duration stepSyncForegroundInterval = Duration(minutes: 5);
  static const Duration stepSyncBackgroundInterval = Duration(minutes: 30);

  // --- BLE Auto-Reconnect & OTA ---
  static const Duration bleAutoReconnectDelay = Duration(seconds: 2);
  static const Duration bleAutoReconnectErrorDelay = Duration(seconds: 30);
  static const Duration bleAutoReconnectMaxDuration = Duration(minutes: 2);
  static const Duration otaAutoReconnectTimeout = Duration(seconds: 45);
}
