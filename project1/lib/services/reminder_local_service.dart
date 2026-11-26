import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/reminder_item.dart';
import 'api_exception.dart';

/// Membaca data pengingat dari file JSON di dalam project (asset).
///
/// Alternatif jika internet terbatas atau API tidak dapat diakses.
/// [loader] dapat diganti pada unit test agar tidak butuh asset bundle.
class ReminderLocalService {
  ReminderLocalService({Future<String> Function(String path)? loader})
      : _loader = loader ?? rootBundle.loadString;

  static const String assetPath = 'assets/data/reminders.json';

  final Future<String> Function(String path) _loader;

  Future<List<ReminderItem>> loadReminders() async {
    try {
      final String response = await _loader(assetPath);
      final decodedData = jsonDecode(response);

      if (decodedData is! List) {
        throw const ApiException('Format local JSON tidak sesuai. Data bukan List.');
      }

      return decodedData
          .map((item) => ReminderItem.fromJson(item as Map<String, dynamic>))
          .toList();
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException(
        'Gagal membaca local JSON. Periksa path atau format file.',
      );
    }
  }
}
