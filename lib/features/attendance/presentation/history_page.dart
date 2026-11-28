import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers.dart';
import '../domain/attendance.dart';
import '../domain/attendance_policy.dart';
import '../../reminders/reminder.dart';
import '../../reminders/reminders_provider.dart';
import '../../reminders/widgets/day_reminders.dart';
import '../../../core/enter_motion.dart';
import '../../../core/surface_card.dart';
import '../../../core/theme.dart';
import 'widgets/attendance_calendar.dart';
import 'widgets/day_detail.dart';

class HistoryPage extends ConsumerStatefulWidget {
  const HistoryPage({super.key});
  @override
  ConsumerState<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends ConsumerState<HistoryPage> {
  late DateTime _month;
  DateTime? _selected;

  @override
  void initState() {
    super.initState();
    final now = AttendancePolicy.wib(DateTime.now());
    _month = DateTime.utc(now.year, now.month);
    _selected = DateTime.utc(now.year, now.month, now.day);
  }

  void _shift(int delta) => setState(() {
    _month = DateTime.utc(_month.year, _month.month + delta);
    _selected = null;
  });

  @override
  Widget build(BuildContext context) {
    final records = ref.watch(attendanceProvider);
    final items = records.asData?.value ?? const <Attendance>[];
    final reminders = ref.watch(remindersProvider).asData?.value ?? const <Reminder>[];
    final now = AttendancePolicy.wib(DateTime.now());
    final today = DateTime.utc(now.year, now.month, now.day);
    final thisMonth = DateTime.utc(now.year, now.month);

    final byDay = <DateTime, Attendance>{};
    var onTime = 0, tardy = 0;
    for (final item in items) {
      final t = item.createdAt;
      if (t == null) continue;
      final d = AttendancePolicy.wib(t);
      byDay[DateTime.utc(d.year, d.month, d.day)] = item;
      final m = DateTime.utc(d.year, d.month);
      if (m == _month) {
        if (AttendancePolicy.status(t) == AttendanceStatus.late) {
          tardy++;
        } else {
          onTime++;
        }
      }
    }
    final present = onTime + tardy;
    final rate = present == 0 ? '–' : '${(onTime * 100 / present).round()}%';
    final reminderDays = <DateTime>{
      for (final r in reminders)
        if (parseDayKey(r.date) != null) parseDayKey(r.date)!,
    };
    // Bebas pindah bulan: 24 bulan ke belakang, 12 bulan ke depan (untuk reminder).
    final canPrev = _month.isAfter(DateTime.utc(thisMonth.year, thisMonth.month - 24));
    final canNext = _month.isBefore(DateTime.utc(thisMonth.year, thisMonth.month + 12));
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
      children: [
        const EnterMotion(
          child: Text(
            'Track your\nattendance',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, height: 1.1, letterSpacing: -1.2),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Check-ins and reminders, day by day.',
          style: TextStyle(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 26),
        const EnterMotion(
          delay: Duration(milliseconds: 80),
          child: Text(
            'Overview statistics',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: -.6),
          ),
        ),
        const SizedBox(height: 14),
        EnterMotion(
          delay: const Duration(milliseconds: 140),
          child: Row(
            children: [
              Expanded(child: _StatTile(value: '$present', label: 'Days present')),
              const SizedBox(width: 10),
              Expanded(child: _StatTile(value: rate, label: 'On time')),
              const SizedBox(width: 10),
              Expanded(child: _StatTile(value: '$tardy', label: 'Late')),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const EnterMotion(
          delay: Duration(milliseconds: 200),
          child: Text(
            'Calendar & Reminders',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: -.6),
          ),
        ),
        const SizedBox(height: 14),
        EnterMotion(
          delay: const Duration(milliseconds: 260),
          child: AttendanceCalendar(
            month: _month,
            selected: _selected,
            today: today,
            byDay: byDay,
            reminderDays: reminderDays,
            onSelect: (day) => setState(() => _selected = day),
            onPrev: canPrev ? () => _shift(-1) : null,
            onNext: canNext ? () => _shift(1) : null,
            onToday: _month == thisMonth
                ? null
                : () => setState(() {
                    _month = thisMonth;
                    _selected = today;
                  }),
          ),
        ),
        const SizedBox(height: 14),
        records.when(
          data: (_) => DayDetail(
            selected: _selected,
            today: today,
            record: _selected == null ? null : byDay[_selected],
            noRecordsAtAll: items.isEmpty,
          ),
          loading: () => const SurfaceCard(
            child: SizedBox(height: 64, child: Center(child: CircularProgressIndicator())),
          ),
          error: (_, _) => TextButton(
            onPressed: () => ref.invalidate(attendanceProvider),
            child: const Text('Could not load. Tap to retry.'),
          ),
        ),
        if (_selected != null) ...[
          const SizedBox(height: 28),
          DayReminders(day: _selected!),
        ],
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.label});
  final String value, label;
  @override
  Widget build(BuildContext context) {
    final p = KlockPalette.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(color: p.cardSoft, borderRadius: BorderRadius.circular(22)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, letterSpacing: -.8),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
