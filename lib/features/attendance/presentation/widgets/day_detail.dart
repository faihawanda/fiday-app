import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/mascot.dart';
import '../../../../core/surface_card.dart';
import '../../../../core/theme.dart';
import '../../domain/attendance.dart';
import '../../domain/attendance_policy.dart';
import 'history_tile.dart';
import 'today_record.dart';

/// Detail absensi untuk tanggal yang dipilih di kalender.
class DayDetail extends StatelessWidget {
  const DayDetail({
    super.key,
    required this.selected,
    required this.today,
    required this.record,
    required this.noRecordsAtAll,
  });
  final DateTime? selected;
  final DateTime today;
  final Attendance? record;
  final bool noRecordsAtAll;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final sel = selected;
    final createdAt = record?.createdAt;
    final wib = createdAt == null ? null : AttendancePolicy.wib(createdAt);
    final status = createdAt == null ? null : AttendancePolicy.status(createdAt);

    final MascotMood mood;
    final String title;
    final String body;
    if (sel == null) {
      mood = MascotMood.friendly;
      title = 'Pick a date';
      body = 'Tap a day on the calendar to see the details.';
    } else if (record != null) {
      if (wib == null) {
        mood = MascotMood.watching;
        title = 'Waiting for the server';
        body = 'Saving…';
      } else {
        mood = status == AttendanceStatus.late ? MascotMood.upset : MascotMood.sly;
        title = '${DateFormat('HH:mm:ss').format(wib)} WIB';
        body = statusText(record!);
      }
    } else if (noRecordsAtAll) {
      mood = MascotMood.confused;
      title = 'No check-ins yet';
      body = 'Once you are at work, check in from Home.';
    } else if (sel.isAfter(today)) {
      mood = MascotMood.watching;
      title = 'Not here yet';
      body = 'This day has not arrived.';
    } else if (sel == today) {
      mood = MascotMood.watching;
      title = 'Not checked in yet';
      body = 'Check in from Home.';
    } else {
      mood = MascotMood.confused;
      title = 'No record';
      body = 'There is no check-in on this day.';
    }

    final chipBg = status == AttendanceStatus.late ? KlockPalette.of(context).orangeFill : KlockPalette.of(context).greenFill;
    return SurfaceCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Mascot(size: 66, mood: mood),
          const SizedBox(width: 16),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              layoutBuilder: (current, previous) => Stack(
                alignment: Alignment.topLeft,
                children: [...previous, if (current != null) current],
              ),
              child: Column(
                key: ValueKey('${sel?.toIso8601String()}-${record?.id}-$noRecordsAtAll'),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (sel != null)
                    Text(
                      DateFormat('EEEE, d MMMM yyyy', 'en').format(sel),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -.4),
                  ),
                  const SizedBox(height: 6),
                  if (record != null && wib != null)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: chipBg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        body,
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ink),
                      ),
                    )
                  else
                    Text(body, style: TextStyle(color: scheme.onSurfaceVariant, height: 1.5)),
                  if (record != null && wib != null) ...[
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 42),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                      onPressed: () => showDialog<void>(
                        context: context,
                        builder: (_) => PhotoDialog(id: record!.id),
                      ),
                      icon: const Icon(Icons.photo_outlined, size: 18),
                      label: const Text('View photo'),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
