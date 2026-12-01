import 'package:flutter/material.dart';

import '../models/reminder_item.dart';
import '../services/reminder_api_service.dart';
import '../services/reminder_local_service.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state.dart';
import '../utils/session.dart';
import '../widgets/auth_guard.dart';

/// Screen "Pengingat Keuangan": menampilkan data dari REST API atau local JSON
/// (API/Data Extension v1.1 / BAB 8).
///
/// Menangani 4 kondisi: loading, error (dengan tombol coba lagi), empty, dan data.
class ReminderPage extends StatefulWidget {
  const ReminderPage({super.key});

  @override
  State<ReminderPage> createState() => _ReminderPageState();
}

class _ReminderPageState extends State<ReminderPage> {
  final ReminderApiService _apiService = ReminderApiService();
  final ReminderLocalService _localService = ReminderLocalService();

  late Future<List<ReminderItem>> _futureReminders;
  bool _useLocal = false;

  @override
  void initState() {
    super.initState();
    _futureReminders = _loadData();
  }

  Future<List<ReminderItem>> _loadData() {
    return _useLocal
        ? _localService.loadReminders()
        : _apiService.fetchReminders();
  }

  void _reload({bool? useLocal}) {
    setState(() {
      if (useLocal != null) _useLocal = useLocal;
      _futureReminders = _loadData();
    });
  }

  Widget _buildLoading() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 12),
          Text(
            'Memuat data...',
            style: TextStyle(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _buildError(Object? error) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.error),
            const SizedBox(height: 12),
            const Text(
              'Data gagal dimuat.',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              error.toString(),
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textMuted),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 240,
              child: ElevatedButton(
                onPressed: () => _reload(),
                child: const Text('Coba Lagi'),
              ),
            ),
            if (!_useLocal) ...[
              const SizedBox(height: 8),
              SizedBox(
                width: 240,
                child: OutlinedButton(
                  onPressed: () => _reload(useLocal: true),
                  child: const Text('Pakai Data Lokal'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildList(List<ReminderItem> reminders) {
    final doneCount = reminders.where((r) => r.completed).length;

    return RefreshIndicator(
      onRefresh: () async {
        _reload();
        try {
          await _futureReminders;
        } catch (_) {
          // Error ditampilkan oleh FutureBuilder (error state).
        }
      },
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        itemCount: reminders.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                '${reminders.length} pengingat • $doneCount selesai',
                style: const TextStyle(color: AppColors.textMuted),
              ),
            );
          }
          final item = reminders[index - 1];
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 15,
                    backgroundColor:
                        item.completed ? AppColors.teal : AppColors.lightTeal,
                    child: Icon(
                      item.completed
                          ? Icons.check
                          : Icons.notifications_none,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: AppColors.textDark,
                            decoration: item.completed
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.description,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '#${item.id}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!UserSession.isLoggedIn) return const LoginRedirect();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengingat Keuangan'),
        actions: [
          IconButton(
            tooltip: 'Muat ulang',
            icon: const Icon(Icons.refresh),
            onPressed: () => _reload(),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
              child: SizedBox(
                width: double.infinity,
                child: SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(
                      value: false,
                      icon: Icon(Icons.cloud_outlined),
                      label: Text('REST API'),
                    ),
                    ButtonSegment(
                      value: true,
                      icon: Icon(Icons.folder_outlined),
                      label: Text('Local JSON'),
                    ),
                  ],
                  selected: {_useLocal},
                  onSelectionChanged: (value) => _reload(useLocal: value.first),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  _useLocal
                      ? 'Sumber: ${ReminderLocalService.assetPath}'
                      : 'Sumber: ${_apiService.url}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ),
            Expanded(
              child: FutureBuilder<List<ReminderItem>>(
                future: _futureReminders,
                builder: (context, snapshot) {
                  // 1. LOADING STATE
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return _buildLoading();
                  }

                  // 2. ERROR STATE
                  if (snapshot.hasError) {
                    return _buildError(snapshot.error);
                  }

                  // 3. EMPTY STATE
                  final reminders = snapshot.data ?? [];
                  if (reminders.isEmpty) {
                    return EmptyState(
                      icon: Icons.notifications_off_outlined,
                      message: 'Belum ada data tersedia.',
                      actionLabel: 'Muat Ulang',
                      onAction: () => _reload(),
                    );
                  }

                  // 4. DATA STATE
                  return _buildList(reminders);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
