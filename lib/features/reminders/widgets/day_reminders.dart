import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/section_header.dart';
import '../../../core/theme.dart';
import '../reminder.dart';
import '../reminders_provider.dart';
import 'add_reminder_sheet.dart';
import 'reminder_tile.dart';

/// Daftar reminder untuk tanggal yang dipilih di kalender Riwayat.
class DayReminders extends ConsumerWidget {
  const DayReminders({super.key, required this.day});
  final DateTime day;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final all = ref.watch(remindersProvider).asData?.value ?? const <Reminder>[];
    final items = remindersForDay(all, dayKey(day));
    final open = items.where((r) => !r.done).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Reminders',
          count: open,
          addLabel: 'Add reminder',
          onAdd: () => showAddReminderSheet(context, initialDay: day),
        ),
        const SizedBox(height: 14),
        if (items.isEmpty)
          Text(
            'No reminders on this day. Tap + to add one.',
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
          )
        else
          for (final r in items) ReminderTile(key: ValueKey(r.id), reminder: r),
      ],
    );
  }
}
