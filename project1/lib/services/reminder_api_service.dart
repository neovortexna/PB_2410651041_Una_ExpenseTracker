import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/reminder_item.dart';
import 'api_exception.dart';

/// Mengambil data pengingat dari REST API publik dengan method GET.
///
/// Endpoint latihan: JSONPlaceholder `/todos` (data contoh, tanpa API key,
/// token, atau autentikasi).
class ReminderApiService {
  ReminderApiService({http.Client? client, String? url})
      : _client = client,
        url = url ?? defaultUrl;

  static const String defaultUrl = 'https://jsonplaceholder.typicode.com/todos';

  final http.Client? _client;
  final String url;

  Future<List<ReminderItem>> fetchReminders() async {
    final client = _client ?? http.Client();
    try {
      final response = await client
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw ApiException(
          'Server mengembalikan status ${response.statusCode}.',
        );
      }

      final decodedData = jsonDecode(response.body);
      if (decodedData is! List) {
        throw const ApiException('Format data tidak sesuai. Response bukan List.');
      }

      // Dibatasi 10 data agar ringan saat praktikum.
      return decodedData
          .take(10)
          .map((item) => ReminderItem.fromJson(item as Map<String, dynamic>))
          .toList();
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException(
        'Waktu tunggu habis (10 detik). Koneksi mungkin lambat.',
      );
    } on FormatException {
      throw const ApiException('Struktur JSON tidak valid.');
    } on http.ClientException {
      throw const ApiException('Tidak dapat terhubung. Periksa koneksi internet.');
    } catch (_) {
      throw const ApiException(
        'Gagal memuat data. Periksa koneksi atau struktur data.',
      );
    } finally {
      // Hanya tutup client yang dibuat di sini (bukan client dari luar).
      if (_client == null) client.close();
    }
  }
}
