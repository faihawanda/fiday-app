import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/auth_providers.dart';
import '../../profile/profile_repository.dart';
import '../../reminders/widgets/reminders_section.dart';
import '../../../core/clock_provider.dart';
import '../../../core/enter_motion.dart';
import '../../../core/theme.dart';
import '../domain/attendance_policy.dart';
import 'providers.dart';
import 'widgets/check_in_card.dart';
import 'widgets/clock_card.dart';
import 'widgets/month_summary.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => ListView(
    padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
    children: [
      const EnterMotion(child: _Greeting()),
      const SizedBox(height: 22),
      const EnterMotion(delay: Duration(milliseconds: 80), child: CheckInCard()),
      const SizedBox(height: 28),
      const EnterMotion(
        delay: Duration(milliseconds: 140),
        child: Text(
          'Today overview',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: -.6),
        ),
      ),
      const SizedBox(height: 14),
      const EnterMotion(delay: Duration(milliseconds: 200), child: ClockCard()),
      const SizedBox(height: 10),
      EnterMotion(
        delay: const Duration(milliseconds: 260),
        child: ref
            .watch(attendanceProvider)
            .when(
              data: (items) => MonthSummary(items: items),
              loading: () => const LinearProgressIndicator(),
              error: (_, _) => const Text('Your records could not be loaded. Check your connection.'),
            ),
      ),
      const SizedBox(height: 32),
      const EnterMotion(delay: Duration(milliseconds: 320), child: RemindersSection()),
    ],
  );
}

class _Greeting extends ConsumerWidget {
  const _Greeting();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = KlockPalette.of(context);
    final scheme = Theme.of(context).colorScheme;
    final clockHour = ref.watch(
      clockProvider.select((value) {
        final t = value.asData?.value;
        return t == null ? null : AttendancePolicy.wib(t).hour;
      }),
    );
    final hour = clockHour ?? AttendancePolicy.wib(DateTime.now()).hour;
    final greeting = hour < 11
        ? 'Good morning'
        : hour < 15
        ? 'Good afternoon'
        : hour < 18
        ? 'Good evening'
        : 'Good night';
    final raw = ref.watch(studentNameProvider).split(' ').first;
    final name = raw.isEmpty ? raw : raw[0].toUpperCase() + raw.substring(1);
    final avatar = ref.watch(avatarProvider).asData?.value;
    return Row(
      children: [
        Expanded(
          child: Text(
            '$greeting,\n$name!',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              height: 1.15,
              letterSpacing: -.9,
              color: scheme.onSurface,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(color: p.blue, shape: BoxShape.circle),
          child: CircleAvatar(
            radius: 26,
            backgroundColor: p.soft,
            backgroundImage: avatar == null ? null : MemoryImage(avatar),
            child: avatar == null ? Icon(Icons.person_rounded, color: p.onSoft) : null,
          ),
        ),
      ],
    );
  }
}
