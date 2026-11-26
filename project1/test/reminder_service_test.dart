import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:project1/services/api_exception.dart';
import 'package:project1/services/reminder_api_service.dart';
import 'package:project1/services/reminder_local_service.dart';

/// Pengujian service tanpa internet (client dan loader dipalsukan).
void main() {
  group('ReminderApiService', () {
    test('status 200 -> list dibatasi 10 data', () async {
      final body =
          '[${List.generate(15, (i) => '{"userId":1,"id":${i + 1},"title":"t$i","completed":false}').join(',')}]';
      final service = ReminderApiService(
        client: MockClient((_) async => http.Response(body, 200)),
      );
      final result = await service.fetchReminders();
      expect(result, hasLength(10));
      expect(result.first.id, 1);
    });

    test('status bukan 200 -> ApiException', () async {
      final service = ReminderApiService(
        client: MockClient((_) async => http.Response('error', 500)),
      );
      expect(service.fetchReminders(), throwsA(isA<ApiException>()));
    });

    test('response bukan List -> ApiException', () async {
      final service = ReminderApiService(
        client: MockClient((_) async => http.Response('{"a":1}', 200)),
      );
      expect(service.fetchReminders(), throwsA(isA<ApiException>()));
    });

    test('JSON tidak valid -> ApiException', () async {
      final service = ReminderApiService(
        client: MockClient((_) async => http.Response('bukan json', 200)),
      );
      expect(service.fetchReminders(), throwsA(isA<ApiException>()));
    });

    test('koneksi gagal -> ApiException', () async {
      final service = ReminderApiService(
        client: MockClient((_) async => throw http.ClientException('gagal')),
      );
      expect(service.fetchReminders(), throwsA(isA<ApiException>()));
    });

    test('response list kosong -> list kosong (empty state)', () async {
      final service = ReminderApiService(
        client: MockClient((_) async => http.Response('[]', 200)),
      );
      expect(await service.fetchReminders(), isEmpty);
    });
  });

  group('ReminderLocalService', () {
    test('membaca JSON local', () async {
      final service = ReminderLocalService(
        loader: (_) async =>
            '[{"id":1,"title":"A","description":"B","completed":true}]',
      );
      final result = await service.loadReminders();
      expect(result, hasLength(1));
      expect(result.first.completed, isTrue);
    });

    test('file kosong [] -> empty', () async {
      final service = ReminderLocalService(loader: (_) async => '[]');
      expect(await service.loadReminders(), isEmpty);
    });

    test('bukan List -> ApiException', () async {
      final service = ReminderLocalService(loader: (_) async => '{"a":1}');
      expect(service.loadReminders(), throwsA(isA<ApiException>()));
    });

    test('file tidak ditemukan -> ApiException', () async {
      final service = ReminderLocalService(
        loader: (_) async => throw Exception('not found'),
      );
      expect(service.loadReminders(), throwsA(isA<ApiException>()));
    });
  });
}
