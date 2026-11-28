import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/filter_pill.dart';
import '../../../core/pill_button.dart';
import '../../../core/theme.dart';
import '../../attendance/domain/attendance_policy.dart';
import '../reminder.dart';
import '../reminders_provider.dart';
import 'reminder_tile.dart';

Future<void> showAddReminderSheet(BuildContext context, {required DateTime initialDay}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      backgroundColor: KlockPalette.of(context).card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (_) => AddReminderSheet(initialDay: initialDay),
    );

class AddReminderSheet extends ConsumerStatefulWidget {
  const AddReminderSheet({super.key, required this.initialDay});
  final DateTime initialDay;
  @override
  ConsumerState<AddReminderSheet> createState() => _AddReminderSheetState();
}

class _AddReminderSheetState extends ConsumerState<AddReminderSheet> {
  final _title = TextEditingController();
  int _color = 0;
  int? _minutes;
  late DateTime _day = widget.initialDay;
  bool _saving = false;

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  DateTime get _today {
    final n = AttendancePolicy.wib(DateTime.now());
    return DateTime.utc(n.year, n.month, n.day);
  }

  Future<void> _pickDate() async {
    final today = _today;
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(_day.year, _day.month, _day.day),
      firstDate: DateTime(today.year - 1, today.month, today.day),
      lastDate: DateTime(today.year + 1, today.month, today.day),
    );
    if (picked != null) setState(() => _day = DateTime.utc(picked.year, picked.month, picked.day));
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: (_minutes ?? 540) ~/ 60, minute: (_minutes ?? 540) % 60),
    );
    if (picked != null) setState(() => _minutes = picked.hour * 60 + picked.minute);
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    await ref
        .read(remindersProvider.notifier)
        .add(title: _title.text, date: dayKey(_day), colorIndex: _color, minutes: _minutes);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final swatches = KlockPalette.of(context).swatches;
    final today = _today;
    final tomorrow = today.add(const Duration(days: 1));
    final isToday = _day == today;
    final isTomorrow = _day == tomorrow;
    final label = TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: scheme.onSurfaceVariant);
    return Padding(
      padding: EdgeInsets.fromLTRB(24, 0, 24, 24 + MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'New reminder',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: -.6),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _title,
              autofocus: true,
              maxLength: 80,
              textCapitalization: TextCapitalization.sentences,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                hintText: 'What do you need to remember?',
                counterText: '',
              ),
            ),
            const SizedBox(height: 18),
            Text('COLOR', style: label),
            const SizedBox(height: 10),
            Row(
              children: [
                for (var i = 0; i < swatches.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Semantics(
                      button: true,
                      selected: _color == i,
                      label: 'Color ${i + 1}',
                      excludeSemantics: true,
                      child: GestureDetector(
                        onTap: () => setState(() => _color = i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: swatches[i],
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: _color == i ? scheme.onSurface : Colors.transparent,
                              width: 2.4,
                            ),
                          ),
                          child: _color == i
                              ? const Icon(Icons.check_rounded, size: 18, color: ink)
                              : null,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            Text('WHEN', style: label),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilterPill(
                  label: 'Today',
                  selected: isToday,
                  onTap: () => setState(() => _day = today),
                ),
                FilterPill(
                  label: 'Tomorrow',
                  selected: isTomorrow,
                  onTap: () => setState(() => _day = tomorrow),
                ),
                FilterPill(
                  label: isToday || isTomorrow ? 'Pick date' : DateFormat('EEE, d MMM', 'en').format(_day),
                  icon: Icons.calendar_today_rounded,
                  selected: !isToday && !isTomorrow,
                  onTap: _pickDate,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                FilterPill(
                  label: _minutes == null ? 'Add time (optional)' : formatMinutes(context, _minutes!),
                  icon: Icons.schedule_rounded,
                  selected: _minutes != null,
                  onTap: _pickTime,
                ),
                if (_minutes != null)
                  IconButton(
                    tooltip: 'Remove time',
                    onPressed: () => setState(() => _minutes = null),
                    icon: Icon(Icons.close_rounded, size: 20, color: scheme.onSurfaceVariant),
                  ),
              ],
            ),
            const SizedBox(height: 22),
            PillButton(
              label: 'Add reminder',
              icon: Icons.check_rounded,
              busy: _saving,
              onPressed: _title.text.trim().isEmpty || _saving ? null : _save,
            ),
          ],
        ),
      ),
    );
  }
}
