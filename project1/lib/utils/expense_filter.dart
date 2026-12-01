import '../models/expense_item.dart';

/// Pilihan urutan daftar pengeluaran (Feature Enhancement v1.3 / BAB 10).
enum ExpenseSort {
  newest('Terbaru'),
  oldest('Terlama'),
  highest('Nominal terbesar'),
  lowest('Nominal terkecil');

  const ExpenseSort(this.label);

  /// Teks yang ditampilkan kepada pengguna.
  final String label;
}

/// Logika cari, filter kategori, dan urutkan pengeluaran.
///
/// Dibuat sebagai fungsi murni (tanpa state dan tanpa widget) agar mudah
/// diuji dan tidak mengubah ExpenseStore (CRUD v0.3 tetap utuh). Fungsi ini
/// tidak mengubah data asli: hasilnya selalu list baru.
class ExpenseFilter {
  ExpenseFilter._();

  /// Menerapkan pencarian, filter kategori, lalu pengurutan.
  ///
  /// - [query]    : kata kunci; dicocokkan (tanpa membedakan huruf besar/kecil)
  ///                dengan nama pengeluaran atau nama kategori. Kosong atau
  ///                hanya spasi berarti semua data lolos.
  /// - [category] : jika diisi, hanya pengeluaran dengan kategori tersebut.
  ///                null berarti semua kategori.
  /// - [sort]     : urutan hasil; default terbaru di atas.
  static List<ExpenseItem> apply(
    Iterable<ExpenseItem> items, {
    String query = '',
    String? category,
    ExpenseSort sort = ExpenseSort.newest,
  }) {
    final keyword = query.trim().toLowerCase();

    final result = items.where((item) {
      if (category != null && item.category != category) return false;
      if (keyword.isEmpty) return true;
      return item.title.toLowerCase().contains(keyword) ||
          item.category.toLowerCase().contains(keyword);
    }).toList();

    result.sort(_comparatorFor(sort));
    return result;
  }

  static int _newestFirst(ExpenseItem a, ExpenseItem b) {
    final byDate = b.date.compareTo(a.date);
    return byDate != 0 ? byDate : b.id.compareTo(a.id);
  }

  static int Function(ExpenseItem, ExpenseItem) _comparatorFor(
    ExpenseSort sort,
  ) {
    switch (sort) {
      case ExpenseSort.newest:
        return _newestFirst;
      case ExpenseSort.oldest:
        return (a, b) => _newestFirst(b, a);
      case ExpenseSort.highest:
        return (a, b) {
          final byAmount = b.amount.compareTo(a.amount);
          return byAmount != 0 ? byAmount : _newestFirst(a, b);
        };
      case ExpenseSort.lowest:
        return (a, b) {
          final byAmount = a.amount.compareTo(b.amount);
          return byAmount != 0 ? byAmount : _newestFirst(a, b);
        };
    }
  }
}
