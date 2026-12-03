import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthkicks_mobile/controllers/ota_update_controller.dart';
import 'package:healthkicks_mobile/models/firmware_release_model.dart';
import 'package:healthkicks_mobile/services/ble/ble_ota_service.dart';
import 'package:healthkicks_mobile/services/firmware/firmware_service.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _StubFirmwareService extends FirmwareService {
  final FirmwareReleaseModel release;
  final bool isNewer;
  final String? savedVersion;
  final DateTime? savedDate;
  String? lastPersistedVersion;
  DateTime? lastPersistedDate;

  _StubFirmwareService({
    required this.release,
    this.isNewer = true,
    this.savedVersion = 'v1.2.0-esp32s3',
    this.savedDate,
  });

  @override
  Future<String?> getLocalInstalledVersion() async => savedVersion;

  @override
  Future<DateTime?> getLocalInstalledDate() async => savedDate;

  @override
  Future<void> saveLocalInstalledFirmware({
    required DateTime installedDate,
    required String version,
  }) async {
    lastPersistedVersion = version;
    lastPersistedDate = installedDate;
  }

  @override
  Future<FirmwareReleaseModel> fetchLatestRelease({
    String? backendUrl,
    String? token,
    String? fallbackS3Url,
  }) async =>
      release;

  @override
  bool isCloudReleaseNewer({
    required DateTime cloudReleaseDate,
    DateTime? installedDate,
    String? cloudVersion,
    String? installedVersion,
  }) =>
      isNewer;
}

class _FakeBleOtaService extends BleOtaService {
  final StreamController<BleOtaProgress> _controller =
      StreamController<BleOtaProgress>.broadcast();
  bool aborted = false;

  @override
  Stream<BleOtaProgress> get progressStream => _controller.stream;

  @override
  bool get isUpdating => false;

  @override
  void abort() {
    aborted = true;
  }

  void emitProgress(BleOtaProgress progress) {
    _controller.add(progress);
  }

  Future<void> close() => _controller.close();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  FirmwareReleaseModel makeRelease({String sha256 = ''}) {
    return FirmwareReleaseModel(
      version: 'v2.0.0-esp32s3',
      downloadUrl: 'https://example.com/firmware/hk_v2.bin',
      sha256: sha256,
      sizeBytes: 4096,
      expiresInSeconds: 900,
      releaseDate: DateTime.utc(2026, 12, 1),
    );
  }

  group('OtaUpdateController', () {
    test('restores cached firmware download on construction', () {
      final fwService = _StubFirmwareService(release: makeRelease());
      fwService.cacheFirmwareDownload(
        CachedFirmwareDownload(
          bytes: Uint8List.fromList([10, 20, 30]),
          fileName: 'cached.bin',
          version: 'v1.9.0-esp32s3',
          sha256: 'abc123',
          isSha256Valid: true,
        ),
      );

      final controller = OtaUpdateController(firmwareService: fwService);
      addTearDown(controller.dispose);

      expect(controller.selectedFileName, 'cached.bin');
      expect(controller.selectedFirmwareBytes, Uint8List.fromList([10, 20, 30]));
      expect(controller.targetFirmwareVersion, 'v1.9.0-esp32s3');
      expect(controller.computedSha256, 'abc123');
      expect(controller.isSha256Valid, isTrue);
    });

    test('initialize loads installed version and cloud release metadata', () async {
      final installedDate = DateTime.utc(2026, 11, 1);
      final fwService = _StubFirmwareService(
        release: makeRelease(),
        isNewer: false,
        savedVersion: 'v2.0.0-esp32s3',
        savedDate: installedDate,
      );

      final controller = OtaUpdateController(firmwareService: fwService);
      addTearDown(controller.dispose);

      await controller.initialize(fallbackS3Url: 'https://example.com/fallback.bin');

      expect(controller.installedFirmwareVersion, 'v2.0.0-esp32s3');
      expect(controller.installedFirmwareDate, installedDate);
      expect(controller.cloudRelease?.version, 'v2.0.0-esp32s3');
      expect(controller.isCloudReleaseNewer, isFalse);
      expect(controller.needsForceDownloadConfirmation, isTrue);
      expect(controller.isCheckingCloud, isFalse);
    });

    test('downloadFromUrl verifies matching SHA-256 and caches binary', () async {
      final payload = Uint8List.fromList([1, 2, 3, 4, 5, 6, 7, 8]);
      final expectedHash = FirmwareService().computeSha256(payload);
      final fwService = _StubFirmwareService(release: makeRelease(sha256: expectedHash));
      final mockHttp = MockClient((request) async {
        expect(request.headers['X-Correlation-ID'], isNotNull);
        return http.Response.bytes(payload, 200);
      });

      final controller = OtaUpdateController(
        firmwareService: fwService,
        httpClient: mockHttp,
      );
      addTearDown(controller.dispose);

      await controller.checkCloudRelease(fallbackS3Url: 'https://example.com/fw.bin');
      final result = await controller.downloadFromUrl(
        'https://example.com/firmware/hk_v2.bin?sig=123',
      );

      expect(result.isSuccess, isTrue);
      expect(result.isSha256Valid, isTrue);
      expect(controller.isSha256Valid, isTrue);
      expect(controller.selectedFileName, 'hk_v2.bin');
      expect(controller.selectedFirmwareBytes, payload);
      expect(fwService.cachedFirmwareDownload?.sha256, expectedHash);
    });

    test('downloadFromUrl flags SHA-256 mismatch and blocks flashing', () async {
      final payload = Uint8List.fromList([9, 8, 7, 6]);
      final fwService = _StubFirmwareService(
        release: makeRelease(sha256: '0' * 64),
      );
      final mockHttp = MockClient((_) async => http.Response.bytes(payload, 200));

      final controller = OtaUpdateController(
        device: BluetoothDevice.fromId('AA:BB:CC:DD:EE:FF'),
        firmwareService: fwService,
        httpClient: mockHttp,
      );
      addTearDown(controller.dispose);

      await controller.checkCloudRelease(fallbackS3Url: 'https://example.com/fw.bin');
      final result = await controller.downloadFromUrl('https://example.com/fw.bin');

      expect(result.isSuccess, isTrue);
      expect(result.isSha256Valid, isFalse);
      expect(controller.canStartFlashing, isFalse);
      expect(
        controller.validateReadyToFlash(),
        OtaFlashValidationError.corruptedSha256,
      );
    });

    test('downloadFromUrl returns failure on HTTP error and resets downloading state', () async {
      final fwService = _StubFirmwareService(release: makeRelease());
      final mockHttp = MockClient((_) async => http.Response('Not Found', 404));

      final controller = OtaUpdateController(
        firmwareService: fwService,
        httpClient: mockHttp,
      );
      addTearDown(controller.dispose);

      final result = await controller.downloadFromUrl('https://example.com/missing.bin');

      expect(result.isSuccess, isFalse);
      expect(result.errorMessage, contains('404'));
      expect(controller.isDownloading, isFalse);
      expect(controller.selectedFirmwareBytes, isNull);
    });

    test('validateReadyToFlash checks device and binary selection', () {
      final fwService = _StubFirmwareService(release: makeRelease());
      final noDeviceController = OtaUpdateController(firmwareService: fwService);
      addTearDown(noDeviceController.dispose);
      expect(
        noDeviceController.validateReadyToFlash(),
        OtaFlashValidationError.noBleDevice,
      );

      final noBinaryController = OtaUpdateController(
        device: BluetoothDevice.fromId('AA:BB:CC:DD:EE:FF'),
        firmwareService: fwService,
      );
      addTearDown(noBinaryController.dispose);
      expect(
        noBinaryController.validateReadyToFlash(),
        OtaFlashValidationError.noBinarySelected,
      );
    });

    test('clearSelectedFirmware resets binary state and firmware cache', () {
      final fwService = _StubFirmwareService(release: makeRelease());
      fwService.cacheFirmwareDownload(
        CachedFirmwareDownload(
          bytes: Uint8List.fromList([1, 2]),
          fileName: 'fw.bin',
          version: 'v2.0.0',
          sha256: 'abc',
          isSha256Valid: true,
        ),
      );

      final controller = OtaUpdateController(firmwareService: fwService);
      addTearDown(controller.dispose);

      controller.clearSelectedFirmware();

      expect(controller.selectedFirmwareBytes, isNull);
      expect(controller.selectedFileName, isNull);
      expect(controller.computedSha256, isNull);
      expect(controller.isSha256Valid, isNull);
      expect(fwService.cachedFirmwareDownload, isNull);
    });

    test('OTA success persists installed version, clears cache, and triggers reconnect', () async {
      final fwService = _StubFirmwareService(release: makeRelease());
      final fakeOta = _FakeBleOtaService();
      var reconnectCalled = false;

      final controller = OtaUpdateController(
        firmwareService: fwService,
        otaService: fakeOta,
        reconnectRebootDelay: Duration.zero,
        onReconnect: () async {
          reconnectCalled = true;
        },
      );
      addTearDown(() async {
        controller.dispose();
        await fakeOta.close();
      });

      await controller.checkCloudRelease(fallbackS3Url: 'https://example.com/fw.bin');
      fakeOta.emitProgress(BleOtaProgress(status: BleOtaStatus.success));

      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(controller.installedFirmwareVersion, 'v2.0.0-esp32s3');
      expect(fwService.lastPersistedVersion, 'v2.0.0-esp32s3');
      expect(controller.selectedFirmwareBytes, isNull);
      expect(reconnectCalled, isTrue);
    });

    test('abortFlashing delegates to BleOtaService', () async {
      final fakeOta = _FakeBleOtaService();
      final controller = OtaUpdateController(otaService: fakeOta);
      addTearDown(() async {
        controller.dispose();
        await fakeOta.close();
      });

      controller.abortFlashing();
      expect(fakeOta.aborted, isTrue);
    });
  });
}
