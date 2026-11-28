import '../../domain/attendance.dart';
import '../../domain/attendance_policy.dart';

/// Catatan absen untuk hari ini (kalender WIB), atau null kalau belum ada.
Attendance? todayRecord(Iterable<Attendance> items, DateTime nowWib) {
  Attendance? today;
  for (final record in items) {
    final date = record.createdAt == null ? null : AttendancePolicy.wib(record.createdAt!);
    if (date?.year == nowWib.year && date?.month == nowWib.month && date?.day == nowWib.day) {
      today = record;
    }
  }
  return today;
}

/// Label status berbahasa Inggris untuk UI.
String statusText(Attendance record) {
  final t = record.createdAt;
  if (t == null) return 'Saving…';
  return AttendancePolicy.status(t) == AttendanceStatus.late ? 'Late' : 'On time';
}
