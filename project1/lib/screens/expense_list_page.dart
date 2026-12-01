import 'package:flutter/material.dart';

import '../data/expense_store.dart';
import '../models/expense_item.dart';
import '../theme/app_theme.dart';
import '../utils/expense_filter.dart';
import '../utils/format.dart';
import '../utils/session.dart';
import '../widgets/auth_guard.dart';
import '../widgets/confirm_delete_dialog.dart';
import '../widgets/empty_state.dart';
import '../widgets/expense_tile.dart';
import 'expense_form_page.dart';

/// Screen "See All": daftar seluruh pengeluaran.
///
/// - READ   : daftar dari ExpenseStore ditampilkan dengan ListView.builder.
/// - CREATE : tombol (+) membuka ExpenseFormPage.
/// - UPDATE : tombol pensil membuka ExpenseFormPage berisi data lama.
/// - DELETE : tombol tempat sampah -> dialog konfirmasi -> hapus.
/// - Empty state tampil jika data kosong.
/// - (v1.3) Cari, filter kategori, dan urutkan daftar (fitur pilihan BAB 10).
class ExpenseListPage extends StatefulWidget {
  const ExpenseListPage({super.key});

  @override
  State<ExpenseListPage> createState() => _ExpenseListPageState();
}

class _ExpenseListPageState extends State<ExpenseListPage> {
  final TextEditingController _searchController = TextEditingController();

  String _query = '';
  String? _category; // null = semua kategori
  ExpenseSort _sort = ExpenseSort.newest;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openForm({ExpenseItem? expense}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ExpenseFormPage(expense: expense),
      ),
    );
  }

  Future<void> _delete(ExpenseItem item) async {
    final confirmed = await confirmDelete(
      context,
      message: 'Hapus pengeluaran "${item.title}"?',
    );
    if (!confirmed || !mounted) return;

    ExpenseStore.instance.deleteExpense(item.id);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Data berhasil dihapus')));
  }

  void _resetFilter() {
    _searchController.clear();
    setState(() {
      _query = '';
      _category = null;
      _sort = ExpenseSort.newest;
    });
  }

  /// Kolom cari + tombol urutkan + chip kategori.
  Widget _buildFilterBar(List<String> categoryNames) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  textInputAction: TextInputAction.search,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Cari pengeluaran atau kategori',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Hapus kata kunci',
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          ),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              PopupMenuButton<ExpenseSort>(
                tooltip: 'Urutkan',
                icon: const Icon(Icons.sort, color: AppColors.teal),
                initialValue: _sort,
                onSelected: (value) => setState(() => _sort = value),
                itemBuilder: (context) => [
                  for (final option in ExpenseSort.values)
                    CheckedPopupMenuItem<ExpenseSort>(
                      value: option,
                      checked: option == _sort,
                      child: Text(option.label),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _categoryChip(label: 'Semua', value: null),
                for (final name in categoryNames)
                  _categoryChip(label: name, value: name),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryChip({required String label, required String? value}) {
    final selected = _category == value;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        selectedColor: AppColors.teal,
        checkmarkColor: Colors.white,
        labelStyle: TextStyle(
          color: selected ? Colors.white : AppColors.textDark,
        ),
        onSelected: (_) => setState(() => _category = value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!UserSession.isLoggedIn) return const LoginRedirect();
    final store = ExpenseStore.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('Semua Pengeluaran')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: store,
          builder: (context, _) {
            final allItems = store.expenses;

            // Data memang kosong (bukan karena filter): empty state v0.3.
            if (allItems.isEmpty) {
              return EmptyState(
                icon: Icons.receipt_long_outlined,
                message: 'Belum ada data. Silakan tambahkan data baru.',
                actionLabel: 'Tambah Pengeluaran',
                onAction: () => _openForm(),
              );
            }

            final categoryNames = [for (final c in store.categories) c.name];
            // Jika kategori terpilih sudah dihapus/diganti nama, anggap
            // "Semua" agar daftar tidak kosong secara misterius.
            final activeCategory =
                categoryNames.contains(_category) ? _category : null;

            final items = ExpenseFilter.apply(
              allItems,
              query: _query,
              category: activeCategory,
              sort: _sort,
            );
            final isFiltered = _query.trim().isNotEmpty ||
                activeCategory != null ||
                _sort != ExpenseSort.newest;
            final total = items.fold<int>(0, (sum, e) => sum + e.amount);

            return Column(
              children: [
                _buildFilterBar(categoryNames),
                Expanded(
                  child: items.isEmpty
                      ? EmptyState(
                          icon: Icons.search_off,
                          message: 'Data tidak ditemukan. '
                              'Coba kata kunci atau kategori lain.',
                          actionLabel: 'Reset Filter',
                          onAction: _resetFilter,
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 96),
                          // +2: header di atas dan tombol "Kembali" di bawah.
                          itemCount: items.length + 2,
                          itemBuilder: (context, index) {
                            if (index == 0) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Riwayat Pengeluaran',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.textDark,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      isFiltered
                                          ? '${items.length} dari '
                                              '${allItems.length} data • '
                                              'Total Rp ${formatRupiah(total)}'
                                          : '${items.length} data • '
                                              'Total Rp ${formatRupiah(total)}',
                                      style: const TextStyle(
                                        color: AppColors.textMuted,
                                      ),
                                    ),
                                    if (isFiltered)
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              'Urutan: ${_sort.label}',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: AppColors.textMuted,
                                              ),
                                            ),
                                          ),
                                          TextButton(
                                            onPressed: _resetFilter,
                                            child: const Text('Reset filter'),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              );
                            }
                            if (index == items.length + 1) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 12),
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(context); // kembali ke Home
                                  },
                                  child: const Text('Kembali'),
                                ),
                              );
                            }
                            final item = items[index - 1];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: ExpenseTile(
                                item: item,
                                showCategory: true,
                                onEdit: () => _openForm(expense: item),
                                onDelete: () => _delete(item),
                              ),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Tambah pengeluaran',
        backgroundColor: AppColors.teal,
        foregroundColor: Colors.white,
        onPressed: () => _openForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
