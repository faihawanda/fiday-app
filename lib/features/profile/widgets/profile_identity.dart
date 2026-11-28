import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/surface_card.dart';
import '../../../core/theme.dart';
import '../../auth/auth_providers.dart';
import 'profile_photo.dart';

class ProfileIdentity extends ConsumerWidget {
  const ProfileIdentity({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = KlockPalette.of(context);
    return SurfaceCard(
      radius: 32,
      child: Column(
        children: [
          const ProfilePhoto(),
          const SizedBox(height: 12),
          Text(
            ref.watch(studentNameProvider),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, letterSpacing: -.8),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(color: p.soft, borderRadius: BorderRadius.circular(20)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.badge_outlined, size: 15, color: p.onSoft),
                const SizedBox(width: 7),
                Text(
                  'Employee account',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: p.onSoft),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
