/// Model pengingat keuangan hasil parsing JSON (API/Data Extension v1.1 / BAB 8).
///
/// Dipisahkan dari `ExpenseItem` (BAB 7, data CRUD di memori) agar tidak
/// konflik. Semua atribut `final` karena data dari API/local JSON bersifat
/// read-only (hanya dibaca dan ditampilkan).
///
/// Model dapat membaca dua bentuk JSON:
///  - Local JSON (assets/data/reminders.json): id, title, description, completed.
///  - REST API JSONPlaceholder /todos: userId, id, title, completed
///    (tidak ada `description`).
class ReminderItem {
  const ReminderItem({
    required this.id,
    required this.title,
    required this.description,
    required this.completed,
  });

  final int id;
  final String title;
  final String description;
  final bool completed;

  factory ReminderItem.fromJson(Map<String, dynamic> json) {
    // Field `description` hanya ada pada local JSON. Pada REST API, teks
    // keterangan dibuat dari field `completed`.
    final bool isDone = json['completed'] == true;
    String descriptionText;
    if (json.containsKey('description')) {
      descriptionText = (json['description'] ?? '').toString();
    } else {
      descriptionText = isDone ? 'Status: selesai' : 'Status: belum selesai';
    }

    return ReminderItem(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: (json['title'] ?? '').toString(),
      description: descriptionText,
      completed: isDone,
    );
  }
}
