import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:http/http.dart' as http;

import '../core/config/network_config.dart';
import '../models/firmware_release_model.dart';
import '../services/api/api_headers.dart';
import '../services/auth/auth_service.dart';
import '../services/ble/ble_connection_manager.dart';
import '../services/ble/ble_ota_service.dart';
import '../services/firmware/firmware_service.dart';

/// Result returned by [OtaUpdateController.downloadFromUrl] so the UI layer
/// can render localized feedback without coupling controller logic to [BuildContext].
class OtaDownloadResult {
  final bool isSuccess;
  final double sizeKb;
  final bool isSha256Valid;
  final String? errorMessage;

  const OtaDownloadResult._({
    required this.isSuccess,
    this.sizeKb = 0,
    this.isSha256Valid = false,
    this.errorMessage,
  });

  factory OtaDownloadResult.success({
    required double sizeKb,
    required bool isSha256Valid,
  }) =>
      OtaDownloadResult._(
        isSuccess: true,
        sizeKb: sizeKb,
        isSha256Valid: isSha256Valid,
      );

  factory OtaDownloadResult.failure(String errorMessage) =>
      OtaDownloadResult._(
        isSuccess: false,
        errorMessage: errorMessage,
      );
}

/// Pre-flight validation errors checked before initiating a BLE OTA transfer.
enum OtaFlashValidationError {
  noBleDevice,
  noBinarySelected,
  corruptedSha256,
}

/// Coordinates firmware version discovery, cloud release checks, S3/URL binary
/// download, cryptographic SHA-256 verification, BLE OTA flashing, and
/// post-reboot auto-reconnection independently of the Flutter widget tree.
class OtaUpdateController extends ChangeNotifier {
  final BluetoothDevice? device;
  final BleOtaService _otaService;
  final FirmwareService _firmwareService;
  final AuthService? authService;
  final BleConnectionManager? bleManager;
  final String? targetDeviceId;
  final Future<void> Function()? onReconnect;
  final http.Client _httpClient;
  final bool _ownsHttpClient;
  final Duration reconnectRebootDelay;

  BleOtaProgress _progress = BleOtaProgress(status: BleOtaStatus.idle);
  StreamSubscription<BleOtaProgress>? _otaSubscription;
  StreamSubscription<BleConnectionStatus>? _bleStatusSub;

  Uint8List? _selectedFirmwareBytes;
  String? _selectedFileName;
  String? _computedSha256;
  bool? _isSha256Valid;

  bool _isCheckingCloud = false;
  String? _cloudCheckError;
  FirmwareReleaseModel? _cloudRelease;
  bool _isCloudReleaseNewer = false;
  bool _isDownloading = false;

  String _installedFirmwareVersion;
  DateTime? _installedFirmwareDate;
  String _targetFirmwareVersion = 'v1.2.1-esp32s3';

  bool _isReconnecting = false;
  bool _reconnectSuccess = false;
  String? _reconnectMessage;
  bool _isDisposed = false;

  OtaUpdateController({
    this.device,
    String initialFirmwareVersion = 'v1.2.0-esp32s3',
    BleOtaService? otaService,
    FirmwareService? firmwareService,
    this.authService,
    this.bleManager,
    this.targetDeviceId,
    this.onReconnect,
    http.Client? httpClient,
    this.reconnectRebootDelay = const Duration(seconds: 3),
  })  : _otaService = otaService ?? BleOtaService(),
        _firmwareService = firmwareService ?? FirmwareService(),
        _httpClient = httpClient ?? http.Client(),
        _ownsHttpClient = httpClient == null,
        _installedFirmwareVersion = initialFirmwareVersion {
    _restoreCachedDownload();
    _otaSubscription = _otaService.progressStream.listen(_handleOtaProgress);
  }

  // --- Public Read-Only State ---

  BleOtaProgress get progress => _progress;
  Stream<BleOtaProgress> get otaProgressStream => _otaService.progressStream;
  bool get isUpdating => _otaService.isUpdating;
  bool get hasDevice => device != null;
  bool get canStartFlashing =>
      hasDevice &&
      _selectedFirmwareBytes != null &&
      !isUpdating &&
      _isSha256Valid != false;

  bool get needsForceDownloadConfirmation =>
      !_isCloudReleaseNewer && _installedFirmwareDate != null;

  Uint8List? get selectedFirmwareBytes => _selectedFirmwareBytes;
  String? get selectedFileName => _selectedFileName;
  String? get computedSha256 => _computedSha256;
  bool? get isSha256Valid => _isSha256Valid;

  bool get isCheckingCloud => _isCheckingCloud;
  String? get cloudCheckError => _cloudCheckError;
  FirmwareReleaseModel? get cloudRelease => _cloudRelease;
  bool get isCloudReleaseNewer => _isCloudReleaseNewer;
  bool get isDownloading => _isDownloading;

  String get installedFirmwareVersion => _installedFirmwareVersion;
  DateTime? get installedFirmwareDate => _installedFirmwareDate;
  String get targetFirmwareVersion => _targetFirmwareVersion;

  bool get isReconnecting => _isReconnecting;
  bool get reconnectSuccess => _reconnectSuccess;
  String? get reconnectMessage => _reconnectMessage;

  // --- Initialization & Cloud Discovery ---

  void _restoreCachedDownload() {
    final cachedDownload = _firmwareService.cachedFirmwareDownload;
    if (cachedDownload == null) return;
    _selectedFirmwareBytes = cachedDownload.bytes;
    _selectedFileName = cachedDownload.fileName;
    _targetFirmwareVersion = cachedDownload.version;
    _computedSha256 = cachedDownload.sha256;
    _isSha256Valid = cachedDownload.isSha256Valid;
  }

  /// Loads cached/BLE-reported installed firmware metadata, then checks the cloud release.
  Future<void> initialize({required String fallbackS3Url}) async {
    await _loadInstalledDeviceInfo();
    await checkCloudRelease(fallbackS3Url: fallbackS3Url);
  }

  Future<void> _loadInstalledDeviceInfo() async {
    try {
      final savedVer = await _firmwareService.getLocalInstalledVersion();
      final savedDate = await _firmwareService.getLocalInstalledDate();
      if (!_isDisposed && savedVer != null) {
        _installedFirmwareVersion = savedVer;
        _installedFirmwareDate = savedDate;
        _notify();
      }

      if (device != null) {
        final info = await _firmwareService.readDeviceFirmwareInfo(device!);
        if (!_isDisposed && info.version != null && info.version!.isNotEmpty) {
          _installedFirmwareVersion = info.version!;
          if (info.buildDate != null) {
            _installedFirmwareDate = info.buildDate;
          }
          _notify();
          unawaited(
            _firmwareService.saveLocalInstalledFirmware(
              installedDate:
                  info.buildDate ?? _installedFirmwareDate ?? DateTime.now().toUtc(),
              version: info.version!,
            ),
          );
        }
      }
    } catch (_) {
      // Non-fatal: continue with default or locally cached firmware metadata.
    }
  }

  /// Fetches the latest firmware release metadata from the backend or S3 fallback.
  Future<void> checkCloudRelease({required String fallbackS3Url}) async {
    if (_isDisposed) return;
    _isCheckingCloud = true;
    _cloudCheckError = null;
    _notify();

    try {
      String? token;
      if (authService != null) {
        try {
          token = await authService!.getValidAccessToken();
        } catch (_) {}
      }

      final release = await _firmwareService.fetchLatestRelease(
        backendUrl: authService?.backendBaseUrl,
        token: token,
        fallbackS3Url: fallbackS3Url,
      );

      if (_isDisposed) return;
      final isNewer = _firmwareService.isCloudReleaseNewer(
        cloudReleaseDate: release.releaseDate,
        installedDate: _installedFirmwareDate,
        cloudVersion: release.version,
        installedVersion: _installedFirmwareVersion,
      );

      _cloudRelease = release;
      if (_selectedFirmwareBytes == null) {
        _targetFirmwareVersion = release.version;
      }
      _isCloudReleaseNewer = isNewer;
      _isCheckingCloud = false;
      _notify();
    } catch (e) {
      if (_isDisposed) return;
      _cloudCheckError = e.toString();
      _isCheckingCloud = false;
      _notify();
    }
  }

  // --- Binary Download & SHA-256 Verification ---

  /// Downloads a firmware binary from [url], verifies its SHA-256 against the
  /// active cloud release (if present), and caches the binary in [FirmwareService].
  Future<OtaDownloadResult> downloadFromUrl(String url) async {
    final trimmedUrl = url.trim();
    if (trimmedUrl.isEmpty) {
      return OtaDownloadResult.failure('Empty firmware URL');
    }

    _isDownloading = true;
    _computedSha256 = null;
    _isSha256Valid = null;
    _notify();

    try {
      final response = await _httpClient.get(
        Uri.parse(trimmedUrl),
        headers: {'X-Correlation-ID': generateCorrelationId()},
      );

      if (response.statusCode != 200) {
        throw Exception('HTTP ${response.statusCode}');
      }

      final downloadedBytes = response.bodyBytes;
      final actualHash = _firmwareService.computeSha256(downloadedBytes);
      final expectedHash = _cloudRelease?.sha256.trim() ?? '';
      final isValid = expectedHash.isEmpty ||
          actualHash == expectedHash.toLowerCase();

      final fileName = trimmedUrl.split('/').last.split('?').first;
      final download = CachedFirmwareDownload(
        bytes: downloadedBytes,
        fileName: fileName.isNotEmpty ? fileName : 'firmware.bin',
        version: _cloudRelease?.version ?? _targetFirmwareVersion,
        sha256: actualHash,
        isSha256Valid: isValid,
      );
      _firmwareService.cacheFirmwareDownload(download);

      if (!_isDisposed) {
        _selectedFirmwareBytes = download.bytes;
        _selectedFileName = download.fileName;
        _targetFirmwareVersion = download.version;
        _computedSha256 = actualHash;
        _isSha256Valid = isValid;
        _isDownloading = false;
        _notify();
      }

      return OtaDownloadResult.success(
        sizeKb: downloadedBytes.length / 1024,
        isSha256Valid: isValid,
      );
    } catch (e) {
      if (!_isDisposed) {
        _isDownloading = false;
        _notify();
      }
      return OtaDownloadResult.failure(e.toString());
    }
  }

  /// Clears the currently selected firmware binary and its cached download.
  void clearSelectedFirmware() {
    _firmwareService.clearCachedFirmwareDownload();
    _selectedFirmwareBytes = null;
    _selectedFileName = null;
    _computedSha256 = null;
    _isSha256Valid = null;
    _notify();
  }

  // --- BLE OTA Flashing & Post-Reboot Reconnection ---

  /// Validates all preconditions before launching a BLE OTA flash session.
  OtaFlashValidationError? validateReadyToFlash() {
    if (device == null) return OtaFlashValidationError.noBleDevice;
    if (_selectedFirmwareBytes == null || _selectedFirmwareBytes!.isEmpty) {
      return OtaFlashValidationError.noBinarySelected;
    }
    if (_isSha256Valid == false) {
      return OtaFlashValidationError.corruptedSha256;
    }
    return null;
  }

  /// Starts streaming the selected firmware binary to the connected BLE device.
  Future<void> startFlashing() async {
    if (validateReadyToFlash() != null) return;
    await _otaService.startUpdate(
      device: device!,
      firmwareBytes: _selectedFirmwareBytes!,
    );
  }

  /// Aborts any active BLE OTA transfer.
  void abortFlashing() {
    _otaService.abort();
  }

  void _handleOtaProgress(BleOtaProgress prog) {
    if (_isDisposed) return;
    _progress = prog;
    _notify();
    if (prog.status == BleOtaStatus.success) {
      unawaited(_onOtaSuccess());
    }
  }

  Future<void> _onOtaSuccess() async {
    final now = DateTime.now().toUtc();
    await _firmwareService.saveLocalInstalledFirmware(
      installedDate: now,
      version: _targetFirmwareVersion,
    );
    _firmwareService.clearCachedFirmwareDownload();

    if (!_isDisposed) {
      _installedFirmwareVersion = _targetFirmwareVersion;
      _installedFirmwareDate = now;
      _selectedFirmwareBytes = null;
      _selectedFileName = null;
      _computedSha256 = null;
      _isSha256Valid = null;
      _notify();
    }

    unawaited(_triggerAutoReconnectAfterReboot());
  }

  Future<void> _triggerAutoReconnectAfterReboot() async {
    if (onReconnect == null && bleManager == null) return;

    if (!_isDisposed) {
      _isReconnecting = true;
      _reconnectSuccess = false;
      _reconnectMessage = 'Attente du redémarrage de la chaussure (3s)...';
      _notify();
    }

    await Future<void>.delayed(reconnectRebootDelay);
    if (_isDisposed) return;

    _reconnectMessage = 'Recherche et reconnexion Bluetooth en cours...';
    _notify();

    _bleStatusSub?.cancel();
    if (bleManager != null) {
      _bleStatusSub = bleManager!.statusStream.listen(_handleBleReconnectStatus);
    }

    try {
      if (onReconnect != null) {
        await onReconnect!();
      } else if (bleManager != null) {
        await bleManager!.startAutoConnect(
          targetDeviceId: targetDeviceId,
          timeout: NetworkConfig.otaAutoReconnectTimeout,
        );
      }
    } catch (e) {
      if (!_isDisposed) {
        _isReconnecting = false;
        _reconnectMessage = 'Reconnexion manuelle requise : $e';
        _notify();
      }
    }
  }

  Future<void> _handleBleReconnectStatus(BleConnectionStatus status) async {
    if (status != BleConnectionStatus.ready || _isDisposed) return;

    final connectedDev = bleManager?.connectedDevice;
    if (connectedDev != null) {
      try {
        final info = await _firmwareService.readDeviceFirmwareInfo(connectedDev);
        if (info.version != null && info.version!.isNotEmpty && !_isDisposed) {
          _installedFirmwareVersion = info.version!;
          if (info.buildDate != null) {
            _installedFirmwareDate = info.buildDate;
          }
        }
      } catch (_) {}
    }

    if (!_isDisposed) {
      _isReconnecting = false;
      _reconnectSuccess = true;
      _reconnectMessage =
          'Chaussure reconnectée avec succès ! (version $_installedFirmwareVersion)';
      _notify();
    }
    await _bleStatusSub?.cancel();
  }

  void _notify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _otaSubscription?.cancel();
    _bleStatusSub?.cancel();
    if (_ownsHttpClient) {
      _httpClient.close();
    }
    super.dispose();
  }
}
