import 'package:flutter_test/flutter_test.dart';
import 'package:project1/models/reminder_item.dart';

/// Pengujian parsing JSON -> ReminderItem (bukti uji API/Data Extension v1.1).
void main() {
  group('ReminderItem.fromJson', () {
    test('membaca JSON local (ada field description)', () {
      final item = ReminderItem.fromJson({
        'id': 1,
        'title': 'Bayar kos bulanan',
        'description': 'Jatuh tempo tanggal 5',
        'completed': false,
      });
      expect(item.id, 1);
      expect(item.title, 'Bayar kos bulanan');
      expect(item.description, 'Jatuh tempo tanggal 5');
      expect(item.completed, isFalse);
    });

    test('membaca JSON REST API JSONPlaceholder (completed true)', () {
      final item = ReminderItem.fromJson({
        'userId': 1,
        'id': 4,
        'title': 'et porro tempora',
        'completed': true,
      });
      expect(item.id, 4);
      expect(item.description, 'Status: selesai');
      expect(item.completed, isTrue);
    });

    test('REST API dengan completed false', () {
      final item = ReminderItem.fromJson({
        'userId': 1,
        'id': 1,
        'title': 'delectus aut autem',
        'completed': false,
      });
      expect(item.description, 'Status: belum selesai');
    });

    test('field hilang -> memakai nilai default aman', () {
      final item = ReminderItem.fromJson({});
      expect(item.id, 0);
      expect(item.title, '');
      expect(item.completed, isFalse);
    });
  });
}
