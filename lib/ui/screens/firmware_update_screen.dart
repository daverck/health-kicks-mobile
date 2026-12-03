import 'dart:async';

import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:material_ui/material_ui.dart';

import '../../controllers/ota_update_controller.dart';
import '../../core/config/app_config.dart';
import '../../core/localization/app_localizations.dart';
import '../../services/auth/auth_service.dart';
import '../../services/ble/ble_connection_manager.dart';
import '../../services/ble/ble_ota_service.dart';
import '../../services/firmware/firmware_service.dart';
import '../widgets/firmware/firmware_binary_picker_card.dart';
import '../widgets/firmware/firmware_cloud_release_card.dart';
import '../widgets/firmware/firmware_device_info_card.dart';
import '../widgets/firmware/ota_progress_dialog.dart';
import '../widgets/firmware/reconnection_banner.dart';

/// Screen allowing the user to select or download an ESP32-S3 firmware binary,
/// verify its cryptographic SHA-256 fingerprint, and flash it over BLE OTA.
class FirmwareUpdateScreen extends StatefulWidget {
  final BluetoothDevice? device;
  final String currentFirmwareVersion;
  final BleOtaService? otaService;
  final FirmwareService? firmwareService;
  final AuthService? authService;
  final BleConnectionManager? bleManager;
  final String? targetDeviceId;
  final Future<void> Function()? onReconnect;
  final OtaUpdateController? controller;

  static const String defaultFirmwareUrl = AppConfig.defaultFirmwareOtaUrl;

  const FirmwareUpdateScreen({
    super.key,
    this.device,
    this.currentFirmwareVersion = 'v1.2.0-esp32s3',
    this.otaService,
    this.firmwareService,
    this.authService,
    this.bleManager,
    this.targetDeviceId,
    this.onReconnect,
    this.controller,
  });

  @override
  State<FirmwareUpdateScreen> createState() => _FirmwareUpdateScreenState();
}

class _FirmwareUpdateScreenState extends State<FirmwareUpdateScreen> {
  late final OtaUpdateController _controller;
  late final bool _ownsController;
  late final TextEditingController _urlController;
  String? _lastSyncedCloudUrl;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        OtaUpdateController(
          device: widget.device,
          initialFirmwareVersion: widget.currentFirmwareVersion,
          otaService: widget.otaService,
          firmwareService: widget.firmwareService,
          authService: widget.authService,
          bleManager: widget.bleManager,
          targetDeviceId: widget.targetDeviceId,
          onReconnect: widget.onReconnect,
        );
    _urlController = TextEditingController(
      text: FirmwareUpdateScreen.defaultFirmwareUrl,
    );
    _controller.addListener(_syncCloudUrlToField);

    unawaited(
      _controller.initialize(fallbackS3Url: _resolveFallbackS3Url()),
    );
  }

  String _resolveFallbackS3Url() {
    final trimmed = _urlController.text.trim();
    return trimmed.isNotEmpty ? trimmed : FirmwareUpdateScreen.defaultFirmwareUrl;
  }

  void _syncCloudUrlToField() {
    final cloudUrl = _controller.cloudRelease?.downloadUrl;
    if (cloudUrl != null && cloudUrl.isNotEmpty && cloudUrl != _lastSyncedCloudUrl) {
      _lastSyncedCloudUrl = cloudUrl;
      _urlController.text = cloudUrl;
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_syncCloudUrlToField);
    if (_ownsController) {
      _controller.dispose();
    }
    _urlController.dispose();
    super.dispose();
  }

  Future<bool> _showForceDownloadConfirmationDialog() async {
    final l10n = appLocalizationsOf(context);
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              const Icon(Icons.info_outline, color: Colors.blue),
              const SizedBox(width: 8),
              Expanded(child: Text(l10n.firmwareUpToDateTitle)),
            ],
          ),
          content: Text(
            l10n.firmwareUpToDateMessage(
              _controller.installedFirmwareVersion,
              _controller.cloudRelease?.version ?? '',
            ),
            style: const TextStyle(fontSize: 13, height: 1.4),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(l10n.firmwareForceDownload),
            ),
          ],
        );
      },
    );
    return result ?? false;
  }

  Future<void> _downloadFromUrl(String url) async {
    if (url.trim().isEmpty) return;

    if (_controller.needsForceDownloadConfirmation) {
      final confirmed = await _showForceDownloadConfirmationDialog();
      if (!confirmed || !mounted) return;
    }

    final result = await _controller.downloadFromUrl(url);
    if (!mounted) return;

    final l10n = appLocalizationsOf(context);
    if (result.isSuccess) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.isSha256Valid
                ? l10n.firmwareDownloadSuccess(result.sizeKb.toStringAsFixed(1))
                : l10n.firmwareSha256Mismatch,
          ),
          backgroundColor: result.isSha256Valid ? Colors.green : Colors.red,
          duration: const Duration(seconds: 4),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.firmwareDownloadFailed(result.errorMessage ?? '')),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _startFlashing() async {
    final l10n = appLocalizationsOf(context);
    final validationError = _controller.validateReadyToFlash();
    if (validationError != null) {
      final (message, color) = switch (validationError) {
        OtaFlashValidationError.noBleDevice => (l10n.firmwareNoBleDevice, Colors.red),
        OtaFlashValidationError.noBinarySelected => (
            l10n.firmwareSelectBinaryPrompt,
            Colors.orange,
          ),
        OtaFlashValidationError.corruptedSha256 => (
            l10n.firmwareCorruptedSha256,
            Colors.red,
          ),
      };
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: color),
      );
      return;
    }

    _showProgressModal();
    await _controller.startFlashing();
  }

  void _showProgressModal() {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => ListenableBuilder(
        listenable: _controller,
        builder: (context, _) => OtaProgressDialog(
          progressStream: _controller.otaProgressStream,
          initialProgress: _controller.progress,
          onAbort: _controller.abortFlashing,
          isReconnecting: _controller.isReconnecting,
          reconnectSuccess: _controller.reconnectSuccess,
          reconnectMessage: _controller.reconnectMessage,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = appLocalizationsOf(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.firmwareUpdateScreenTitle),
      ),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ReconnectionBanner(
              isReconnecting: _controller.isReconnecting,
              reconnectSuccess: _controller.reconnectSuccess,
              reconnectMessage: _controller.reconnectMessage,
            ),
            FirmwareDeviceInfoCard(
              device: _controller.device,
              installedVersion: _controller.installedFirmwareVersion,
              installedDate: _controller.installedFirmwareDate,
            ),
            const SizedBox(height: 16),
            FirmwareCloudReleaseCard(
              isCheckingCloud: _controller.isCheckingCloud,
              cloudCheckError: _controller.cloudCheckError,
              cloudRelease: _controller.cloudRelease,
              isCloudReleaseNewer: _controller.isCloudReleaseNewer,
              installedVersion: _controller.installedFirmwareVersion,
              onCheckCloud: () => _controller.checkCloudRelease(
                fallbackS3Url: _resolveFallbackS3Url(),
              ),
            ),
            const SizedBox(height: 16),
            FirmwareBinaryPickerCard(
              selectedFirmwareBytes: _controller.selectedFirmwareBytes,
              selectedFileName: _controller.selectedFileName,
              targetFirmwareVersion: _controller.targetFirmwareVersion,
              computedSha256: _controller.computedSha256,
              isSha256Valid: _controller.isSha256Valid,
              onClearFile: _controller.clearSelectedFirmware,
              urlController: _urlController,
              isDownloading: _controller.isDownloading,
              isUpdating: _controller.isUpdating,
              onDownloadFromUrl: _downloadFromUrl,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.cloud_upload_outlined),
              label: Text(
                l10n.firmwareLaunchOtaButton,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              onPressed: _controller.canStartFlashing ? _startFlashing : null,
            ),
          ],
        ),
      ),
    );
  }
}
