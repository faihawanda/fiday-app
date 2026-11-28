import 'package:flutter/material.dart';

import '../../../../core/theme.dart';
import '../../domain/attendance.dart';
import '../../domain/attendance_policy.dart';

/// Dua kartu kecil (bento) di bawah kartu hero: hitungan bulan ini.
class MonthSummary extends StatelessWidget {
  const MonthSummary({super.key, required this.items});
  final List<Attendance> items;
  @override
  Widget build(BuildContext context) {
    final now = AttendancePolicy.wib(DateTime.now());
    var onTime = 0, tardy = 0;
    for (final item in items) {
      final t = item.createdAt;
      if (t == null) continue;
      final d = AttendancePolicy.wib(t);
      if (d.year != now.year || d.month != now.month) continue;
      if (AttendancePolicy.status(t) == AttendanceStatus.late) {
        tardy++;
      } else {
        onTime++;
      }
    }
    return Row(
      children: [
        Expanded(child: _tile('On time', onTime, KlockPalette.of(context).greenFill)),
        const SizedBox(width: 10),
        Expanded(child: _tile('Late', tardy, KlockPalette.of(context).orangeFill)),
      ],
    );
  }

  Widget _tile(String label, int value, Color bg) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(28)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '$label · this month',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ink),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '$value',
              style: const TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.w800,
                letterSpacing: -1.5,
                height: 1,
                color: ink,
              ),
            ),
            const SizedBox(width: 6),
            Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Text(
                value == 1 ? 'day' : 'days',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: ink),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
