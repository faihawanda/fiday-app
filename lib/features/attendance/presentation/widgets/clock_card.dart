import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/clock_provider.dart';
import '../../../../core/mascot.dart';
import '../../../../core/theme.dart';
import '../../domain/attendance.dart';
import '../../domain/attendance_policy.dart';
import '../providers.dart';
import 'today_record.dart';

/// Kartu hero biru: jam besar, tanggal, dan maskot yang ikut membaca status hari ini.
class ClockCard extends ConsumerWidget {
  const ClockCard({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = AttendancePolicy.wib(ref.watch(clockProvider).asData?.value ?? DateTime.now());
    final today = todayRecord(ref.watch(attendanceProvider).asData?.value ?? <Attendance>[], now);
    final p = KlockPalette.of(context);
    final mood = today == null
        ? MascotMood.friendly
        : today.createdAt == null
        ? MascotMood.watching
        : AttendancePolicy.status(today.createdAt!) == AttendanceStatus.late
        ? MascotMood.upset
        : MascotMood.joy;
    final caption = today == null ? 'Work starts at 07:00 WIB' : 'Checked in · ${statusText(today)}';
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: p.hero, borderRadius: BorderRadius.circular(32)),
      child: Stack(
        children: [
          Positioned(right: -60, top: -80, child: _ring(230)),
          Positioned(right: 40, bottom: -110, child: _ring(190)),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 22, 18, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat('EEEE, d MMM', 'en').format(now),
                  style: TextStyle(
                    color: p.onHero,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: FittedBox(
                        alignment: Alignment.centerLeft,
                        fit: BoxFit.scaleDown,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              DateFormat('HH:mm').format(now),
                              style: TextStyle(
                                fontSize: 64,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -3,
                                height: 1,
                                color: p.onHero,
                                fontFeatures: const [FontFeature.tabularFigures()],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 6, bottom: 8),
                              child: Text(
                                DateFormat(':ss').format(now),
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                  color: p.onHero.withValues(alpha: .75),
                                  fontFeatures: const [FontFeature.tabularFigures()],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Mascot(size: 84, mood: mood),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  caption,
                  style: TextStyle(
                    color: p.onHero,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _ring(double size) => IgnorePointer(
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: .08),
      ),
    ),
  );
}
