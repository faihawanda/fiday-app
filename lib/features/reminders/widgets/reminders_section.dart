import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/filter_pill.dart';
import '../../../core/mascot.dart';
import '../../../core/section_header.dart';
import '../../../core/surface_card.dart';
import '../../../core/theme.dart';
import '../../attendance/domain/attendance_policy.dart';
import '../reminder.dart';
import '../reminders_provider.dart';
import 'add_reminder_sheet.dart';
import 'reminder_tile.dart';

enum _Filter { all, todo, done }

/// Mini to-do "Today's reminders" di Beranda.
class RemindersSection extends ConsumerStatefulWidget {
  const RemindersSection({super.key});
  @override
  ConsumerState<RemindersSection> createState() => _RemindersSectionState();
}

class _RemindersSectionState extends ConsumerState<RemindersSection> {
  _Filter _filter = _Filter.all;

  @override
  Widget build(BuildContext context) {
    final now = AttendancePolicy.wib(DateTime.now());
    final today = DateTime.utc(now.year, now.month, now.day);
    final state = ref.watch(remindersProvider);
    final items = remindersForDay(state.asData?.value ?? const <Reminder>[], dayKey(today));
    final open = items.where((r) => !r.done).length;
    final visible = switch (_filter) {
      _Filter.all => items,
      _Filter.todo => items.where((r) => !r.done).toList(),
      _Filter.done => items.where((r) => r.done).toList(),
    };
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: "Today's reminders",
          count: open,
          addLabel: 'Add reminder',
          onAdd: () => showAddReminderSheet(context, initialDay: today),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          children: [
            FilterPill(
              label: 'All',
              selected: _filter == _Filter.all,
              onTap: () => setState(() => _filter = _Filter.all),
            ),
            FilterPill(
              label: 'To do',
              selected: _filter == _Filter.todo,
              onTap: () => setState(() => _filter = _Filter.todo),
            ),
            FilterPill(
              label: 'Done',
              selected: _filter == _Filter.done,
              onTap: () => setState(() => _filter = _Filter.done),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (state.isLoading && !state.hasValue)
          const LinearProgressIndicator()
        else if (state.hasError && !state.hasValue)
          const Text('Reminders could not be loaded.')
        else if (items.isEmpty)
          SurfaceCard(
            child: Row(
              children: [
                const Mascot(size: 56),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Nothing planned yet', style: TextStyle(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(
                        'Tap + to add a reminder for today.',
                        style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        else if (visible.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              _filter == _Filter.todo ? 'All done. Nice work!' : 'Nothing completed yet.',
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
          )
        else
          for (final r in visible) ReminderTile(key: ValueKey(r.id), reminder: r),
      ],
    );
  }
}
