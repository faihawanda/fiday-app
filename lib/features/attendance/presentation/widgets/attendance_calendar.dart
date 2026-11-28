import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/surface_card.dart';
import '../../../../core/theme.dart';
import '../../domain/attendance.dart';
import '../../domain/attendance_policy.dart';

/// Kalender bulanan (Senin di kolom pertama). Hari dengan status yang sama
/// dan berurutan di satu baris disambung jadi satu "pill" panjang.
/// Semua tanggal bertipe UTC yang berisi tanggal kalender WIB.
class AttendanceCalendar extends StatelessWidget {
  const AttendanceCalendar({
    super.key,
    required this.month,
    required this.selected,
    required this.today,
    required this.byDay,
    required this.reminderDays,
    required this.onSelect,
    required this.onPrev,
    required this.onNext,
    this.onToday,
  });
  final DateTime month;
  final DateTime? selected;
  final DateTime today;
  final Map<DateTime, Attendance> byDay;
  final Set<DateTime> reminderDays;
  final ValueChanged<DateTime> onSelect;
  final VoidCallback? onPrev, onNext;

  /// Muncul hanya saat bulan yang tampil bukan bulan ini.
  final VoidCallback? onToday;

  static const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    final p = KlockPalette.of(context);
    final scheme = Theme.of(context).colorScheme;
    final first = DateTime.utc(month.year, month.month, 1);
    final days = DateTime.utc(month.year, month.month + 1, 0).day;
    final lead = first.weekday - 1;
    final rows = ((lead + days) / 7).ceil();

    AttendanceStatus? statusOf(int d) {
      if (d < 1 || d > days) return null;
      final t = byDay[DateTime.utc(month.year, month.month, d)]?.createdAt;
      return t == null ? null : AttendancePolicy.status(t);
    }

    final navStyle = IconButton.styleFrom(
      backgroundColor: p.cardSoft,
      foregroundColor: scheme.onSurface,
      disabledBackgroundColor: p.cardSoft.withValues(alpha: .5),
      disabledForegroundColor: scheme.onSurfaceVariant.withValues(alpha: .4),
    );
    return SurfaceCard(
      padding: 18,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    DateFormat('MMMM yyyy', 'en').format(first),
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -.4),
                  ),
                ),
              ),
              if (onToday != null) ...[
                IconButton(
                  tooltip: 'Jump to today',
                  onPressed: onToday,
                  style: navStyle,
                  icon: const Icon(Icons.today_rounded, size: 20),
                ),
                const SizedBox(width: 6),
              ],
              IconButton(
                tooltip: 'Previous month',
                onPressed: onPrev,
                style: navStyle,
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              const SizedBox(width: 6),
              IconButton(
                tooltip: 'Next month',
                onPressed: onNext,
                style: navStyle,
                icon: const Icon(Icons.chevron_right_rounded),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (final label in _weekdays)
                Expanded(
                  child: Center(
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          for (var r = 0; r < rows; r++)
            Row(
              children: [
                for (var c = 0; c < 7; c++)
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: _cell(context, r * 7 + c - lead + 1, days, c, statusOf),
                    ),
                  ),
              ],
            ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 18,
            runSpacing: 8,
            children: [
              _legend(context, KlockPalette.of(context).greenFill, 'On time'),
              _legend(context, KlockPalette.of(context).orangeFill, 'Late'),
              _legend(context, KlockPalette.of(context).blue, 'Has reminder', small: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cell(
    BuildContext context,
    int day,
    int days,
    int col,
    AttendanceStatus? Function(int) statusOf,
  ) {
    if (day < 1 || day > days) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    final key = DateTime.utc(month.year, month.month, day);
    final status = statusOf(day);
    final joinLeft = status != null && col > 0 && statusOf(day - 1) == status;
    final joinRight = status != null && col < 6 && statusOf(day + 1) == status;
    final isSelected = selected == key;
    final isToday = key == today;
    final isFuture = key.isAfter(today);
    final hasReminder = reminderDays.contains(key);
    final isWeekend = col >= 5;
    final bg = status == AttendanceStatus.onTime
        ? KlockPalette.of(context).greenFill
        : status == AttendanceStatus.late
        ? KlockPalette.of(context).orangeFill
        : Colors.transparent;
    final Color fg;
    if (isSelected) {
      fg = scheme.surface;
    } else if (status != null) {
      fg = ink;
    } else if (isFuture || isWeekend) {
      fg = scheme.onSurface.withValues(alpha: .4);
    } else {
      fg = scheme.onSurface;
    }
    const round = Radius.circular(999);
    final statusText = status == null
        ? ''
        : status == AttendanceStatus.late
        ? ', late'
        : ', on time';
    return Semantics(
      button: true,
      selected: isSelected,
      label: '${DateFormat('d MMMM', 'en').format(key)}$statusText${hasReminder ? ', has reminder' : ''}',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onSelect(key),
        child: Padding(
          padding: EdgeInsets.fromLTRB(joinLeft ? 0 : 3, 3, joinRight ? 0 : 3, 3),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.horizontal(
                left: joinLeft ? Radius.zero : round,
                right: joinRight ? Radius.zero : round,
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedScale(
                  scale: isSelected ? 1 : 0,
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutBack,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(color: scheme.onSurface, shape: BoxShape.circle),
                  ),
                ),
                Text(
                  '$day',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isToday || status != null || isSelected ? FontWeight.w800 : FontWeight.w500,
                    color: fg,
                  ),
                ),
                if (isToday && !isSelected)
                  Positioned(
                    top: 3,
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(color: scheme.onSurface, shape: BoxShape.circle),
                    ),
                  ),
                if (hasReminder && !isSelected)
                  Positioned(
                    bottom: 3,
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(color: KlockPalette.of(context).blue, shape: BoxShape.circle),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _legend(BuildContext context, Color color, String label, {bool small = false}) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: small ? 8 : 12,
        height: small ? 8 : 12,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
      const SizedBox(width: 7),
      Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    ],
  );
}
