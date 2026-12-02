import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';

import 'package:healthkicks_mobile/controllers/dashboard_log_store.dart';
import 'package:healthkicks_mobile/services/sms/fall_sms_status_reporter.dart';

void main() {
  group('DashboardLogStore', () {
    test('adds entries with default tag color and supports clear()', () {
      final store = DashboardLogStore();
      store.add('BLE', 'Connected');
      store.add('ERROR', 'Boom');
      store.add('CUSTOM', 'Override', color: Colors.pink);

      expect(store.entries.length, equals(3));
      expect(store.entries[0].tag, equals('BLE'));
      expect(store.entries[0].color, equals(Colors.blue));
      expect(store.entries[1].color, equals(Colors.red));
      expect(store.entries[2].color, equals(Colors.pink));

      store.clear();
      expect(store.entries, isEmpty);
    });

    test('maps unknown tags to Colors.grey', () {
      expect(DashboardLogStore.colorForTag('UNKNOWN_TAG'), equals(Colors.grey));
    });
  });

  group('FallSmsStatusReporter', () {
    test('returns true and posts expected JSON payload on HTTP 200', () async {
      late http.Request captured;
      final logs = <String>[];
      final mockClient = MockClient((request) async {
        captured = request;
        return http.Response('{"status":"ok"}', 200);
      });

      final reporter = FallSmsStatusReporter(
        httpClient: mockClient,
        onLog: (tag, message, {color}) => logs.add('$tag:$message'),
      );

      final ok = await reporter.reportStatus(42, true, null);
      expect(ok, isTrue);
      expect(captured.method, equals('POST'));
      expect(captured.url.path, endsWith('/api/v1/fall-alerts/sms-status'));

      final decoded = jsonDecode(captured.body) as Map<String, dynamic>;
      expect(decoded['notification_id'], equals(42));
      expect(decoded['sms_status'], equals('SENT'));
      expect(decoded['error_message'], isNull);
      expect(decoded['sent_at'], isA<int>());
      expect(logs.any((l) => l.contains('#42')), isTrue);
    });

    test('returns false and logs warning on non-200 HTTP response', () async {
      final logs = <String>[];
      final mockClient = MockClient((_) async => http.Response('err', 503));

      final reporter = FallSmsStatusReporter(
        httpClient: mockClient,
        onLog: (tag, message, {color}) => logs.add('$tag:$message'),
      );

      final ok = await reporter.reportStatus(99, false, 'NO_SERVICE');
      expect(ok, isFalse);
      expect(logs.any((l) => l.contains('503') && l.contains('#99')), isTrue);
    });

    test('returns false and catches network exceptions gracefully', () async {
      final logs = <String>[];
      final mockClient = MockClient((_) async => throw Exception('offline'));

      final reporter = FallSmsStatusReporter(
        httpClient: mockClient,
        onLog: (tag, message, {color}) => logs.add('$tag:$message'),
      );

      final ok = await reporter.reportStatus(7, true, null);
      expect(ok, isFalse);
      expect(logs.any((l) => l.contains('offline')), isTrue);
    });
  });
}
