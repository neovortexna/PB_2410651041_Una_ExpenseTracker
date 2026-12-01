import 'package:flutter_test/flutter_test.dart';
import 'package:project1/models/expense_item.dart';
import 'package:project1/utils/expense_filter.dart';

void main() {
  // Data contoh (simulasi), tanggal tetap agar hasil uji stabil.
  final items = <ExpenseItem>[
    ExpenseItem(
      id: 1,
      title: 'Makan',
      amount: 20000,
      category: 'Food & Dining',
      date: DateTime(2026, 11, 26),
    ),
    ExpenseItem(
      id: 2,
      title: 'Bensin',
      amount: 50000,
      category: 'Transportation',
      date: DateTime(2026, 11, 25),
    ),
    ExpenseItem(
      id: 3,
      title: 'Kuota Internet',
      amount: 25000,
      category: 'Other',
      date: DateTime(2026, 11, 24),
    ),
    ExpenseItem(
      id: 4,
      title: 'Bayar Kos',
      amount: 700000,
      category: 'Rent',
      date: DateTime(2026, 11, 23),
    ),
    ExpenseItem(
      id: 5,
      title: 'Makan Siang',
      amount: 15000,
      category: 'Food & Dining',
      date: DateTime(2026, 11, 21),
    ),
  ];

  List<int> ids(List<ExpenseItem> list) => [for (final e in list) e.id];

  group('ExpenseFilter - pencarian', () {
    test('tanpa filter: semua data, terbaru di atas', () {
      expect(ids(ExpenseFilter.apply(items)), [1, 2, 3, 4, 5]);
    });

    test('kata kunci ada pada nama', () {
      expect(ids(ExpenseFilter.apply(items, query: 'makan')), [1, 5]);
    });

    test('tidak membedakan huruf besar/kecil dan mengabaikan spasi tepi', () {
      expect(ids(ExpenseFilter.apply(items, query: '  MAKAN  ')), [1, 5]);
    });

    test('kata kunci juga mencocokkan nama kategori', () {
      expect(ids(ExpenseFilter.apply(items, query: 'rent')), [4]);
    });

    test('kata kunci tidak ada -> hasil kosong', () {
      expect(
        ExpenseFilter.apply(items, query: 'tidak-ada-data-ini'),
        isEmpty,
      );
    });

    test('kata kunci kosong atau hanya spasi -> semua data', () {
      expect(ids(ExpenseFilter.apply(items, query: '')), [1, 2, 3, 4, 5]);
      expect(ids(ExpenseFilter.apply(items, query: '   ')), [1, 2, 3, 4, 5]);
    });
  });

  group('ExpenseFilter - kategori', () {
    test('hanya kategori terpilih', () {
      expect(
        ids(ExpenseFilter.apply(items, category: 'Food & Dining')),
        [1, 5],
      );
    });

    test('kategori null -> semua kategori', () {
      expect(ids(ExpenseFilter.apply(items, category: null)).length, 5);
    });

    test('kategori tanpa data -> kosong', () {
      expect(ExpenseFilter.apply(items, category: 'Hiburan'), isEmpty);
    });

    test('kategori digabung dengan kata kunci', () {
      expect(
        ids(
          ExpenseFilter.apply(
            items,
            query: 'siang',
            category: 'Food & Dining',
          ),
        ),
        [5],
      );
      expect(
        ExpenseFilter.apply(items, query: 'bensin', category: 'Rent'),
        isEmpty,
      );
    });
  });

  group('ExpenseFilter - urutan', () {
    test('terlama di atas', () {
      expect(
        ids(ExpenseFilter.apply(items, sort: ExpenseSort.oldest)),
        [5, 4, 3, 2, 1],
      );
    });

    test('nominal terbesar di atas', () {
      expect(
        ids(ExpenseFilter.apply(items, sort: ExpenseSort.highest)),
        [4, 2, 3, 1, 5],
      );
    });

    test('nominal terkecil di atas', () {
      expect(
        ids(ExpenseFilter.apply(items, sort: ExpenseSort.lowest)),
        [5, 1, 3, 2, 4],
      );
    });

    test('nominal sama -> yang lebih baru di atas', () {
      final tie = [
        ExpenseItem(
          id: 10,
          title: 'A',
          amount: 1000,
          category: 'Other',
          date: DateTime(2026, 11, 1),
        ),
        ExpenseItem(
          id: 11,
          title: 'B',
          amount: 1000,
          category: 'Other',
          date: DateTime(2026, 11, 2),
        ),
      ];
      expect(ids(ExpenseFilter.apply(tie, sort: ExpenseSort.highest)), [11, 10]);
      expect(ids(ExpenseFilter.apply(tie, sort: ExpenseSort.lowest)), [11, 10]);
    });

    test('urutan berlaku pada hasil yang sudah difilter', () {
      expect(
        ids(
          ExpenseFilter.apply(
            items,
            category: 'Food & Dining',
            sort: ExpenseSort.highest,
          ),
        ),
        [1, 5],
      );
    });
  });

  group('ExpenseFilter - keamanan data', () {
    test('tidak mengubah list asli', () {
      final before = ids(items);
      ExpenseFilter.apply(items, sort: ExpenseSort.highest, query: 'a');
      expect(ids(items), before);
    });

    test('list kosong menghasilkan list kosong', () {
      expect(ExpenseFilter.apply(const <ExpenseItem>[]), isEmpty);
    });

    test('setiap pilihan urutan punya label', () {
      for (final sort in ExpenseSort.values) {
        expect(sort.label, isNotEmpty);
      }
    });
  });
}
