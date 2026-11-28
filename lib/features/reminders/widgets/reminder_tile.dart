import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme.dart';
import '../reminder.dart';
import '../reminders_provider.dart';

String formatMinutes(BuildContext context, int minutes) =>
    TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60).format(context);

class ReminderTile extends ConsumerWidget {
  const ReminderTile({super.key, required this.reminder});
  final Reminder reminder;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = KlockPalette.of(context);
    final scheme = Theme.of(context).colorScheme;
    final swatches = p.swatches;
    final color = swatches[reminder.colorIndex % swatches.length];
    final done = reminder.done;
    final notifier = ref.read(remindersProvider.notifier);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Semantics(
        checked: done,
        label: reminder.title,
        child: Material(
          color: p.card,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: p.hairline),
          ),
          child: InkWell(
            onTap: () => notifier.toggle(reminder.id),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: done ? color : Colors.transparent,
                      border: Border.all(color: color, width: 2.4),
                    ),
                    child: done
                        ? const Icon(Icons.check_rounded, size: 18, color: ink)
                        : null,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            decoration: done ? TextDecoration.lineThrough : TextDecoration.none,
                            color: done ? scheme.onSurfaceVariant : scheme.onSurface,
                          ),
                          child: Text(reminder.title),
                        ),
                        if (reminder.minutes != null) ...[
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Icon(Icons.schedule_rounded, size: 13, color: scheme.onSurfaceVariant),
                              const SizedBox(width: 4),
                              Text(
                                formatMinutes(context, reminder.minutes!),
                                style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Delete reminder',
                    visualDensity: VisualDensity.compact,
                    onPressed: () => notifier.remove(reminder.id),
                    icon: Icon(Icons.close_rounded, size: 20, color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
