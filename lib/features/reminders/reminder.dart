/// Satu reminder (to-do ringan). `date` = hari kalender WIB, format yyyy-MM-dd.
class Reminder {
  const Reminder({
    required this.id,
    required this.title,
    required this.date,
    required this.colorIndex,
    this.minutes,
    this.done = false,
  });
  final String id;
  final String title;
  final String date;
  final int colorIndex;

  /// Menit sejak 00:00 (opsional). Hanya label waktu, bukan notifikasi.
  final int? minutes;
  final bool done;

  Reminder copyWith({bool? done}) => Reminder(
    id: id,
    title: title,
    date: date,
    colorIndex: colorIndex,
    minutes: minutes,
    done: done ?? this.done,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'date': date,
    'colorIndex': colorIndex,
    'minutes': minutes,
    'done': done,
  };

  factory Reminder.fromJson(Map<String, dynamic> json) => Reminder(
    id: json['id'] as String,
    title: json['title'] as String,
    date: json['date'] as String,
    colorIndex: (json['colorIndex'] as num?)?.toInt() ?? 0,
    minutes: (json['minutes'] as num?)?.toInt(),
    done: json['done'] as bool? ?? false,
  );
}

/// Kunci hari "yyyy-MM-dd" dari tanggal kalender (pakai tanggal WIB).
String dayKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Kebalikan dari [dayKey]. Mengembalikan null kalau formatnya tidak valid.
DateTime? parseDayKey(String key) {
  final parts = key.split('-');
  if (parts.length != 3) return null;
  final y = int.tryParse(parts[0]), m = int.tryParse(parts[1]), d = int.tryParse(parts[2]);
  if (y == null || m == null || d == null) return null;
  return DateTime.utc(y, m, d);
}
