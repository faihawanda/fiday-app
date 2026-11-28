import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/clock_provider.dart';
import '../../../../core/pill_button.dart';
import '../../../../core/theme.dart';
import '../../domain/attendance.dart';
import '../../domain/attendance_policy.dart';
import '../capture_page.dart';
import '../providers.dart';
import 'today_record.dart';

/// Tombol aksi utama: "Check in now" (pill gelap) atau status kalau sudah absen.
class CheckInCard extends ConsumerWidget {
  const CheckInCard({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final records = ref.watch(attendanceProvider);
    final now = AttendancePolicy.wib(ref.watch(clockProvider).asData?.value ?? DateTime.now());
    final today = todayRecord(records.asData?.value ?? <Attendance>[], now);
    final p = KlockPalette.of(context);
    final status = today?.createdAt == null ? null : AttendancePolicy.status(today!.createdAt!);
    final bg = status == AttendanceStatus.onTime
        ? KlockPalette.of(context).greenFill
        : status == AttendanceStatus.late
        ? KlockPalette.of(context).orangeFill
        : p.soft;
    final fg = status == null ? p.onSoft : ink;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (today == null)
          PillButton(
            label: 'Check in now',
            icon: Icons.photo_camera_rounded,
            onPressed: !records.hasValue
                ? null
                : () => Navigator.of(
                    context,
                  ).push(MaterialPageRoute<void>(builder: (_) => const CapturePage())),
          )
        else
          Container(
            height: 60,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle_rounded, size: 22, color: fg),
                const SizedBox(width: 10),
                Text(
                  'Checked in · ${statusText(today)}',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: fg),
                ),
              ],
            ),
          ),
        if (records.hasError)
          TextButton(
            onPressed: () => ref.invalidate(attendanceProvider),
            child: const Text('Not connected · Retry'),
          ),
      ],
    );
  }
}
