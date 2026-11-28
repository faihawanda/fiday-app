import 'package:flutter/material.dart';

import '../../core/enter_motion.dart';
import '../../core/surface_card.dart';
import '../../core/theme.dart';
import '../../core/theme_picker.dart';
import 'widgets/logout_button.dart';
import 'widgets/profile_identity.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    final p = KlockPalette.of(context);
    final scheme = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
      children: [
        const EnterMotion(
          child: Text(
            'Your profile',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -1.2),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Add your best photo so the team knows you.',
          style: TextStyle(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 24),
        const EnterMotion(delay: Duration(milliseconds: 100), child: ProfileIdentity()),
        const SizedBox(height: 14),
        EnterMotion(
          delay: const Duration(milliseconds: 160),
          child: SurfaceCard(
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: p.soft, shape: BoxShape.circle),
                  child: Icon(Icons.palette_outlined, size: 22, color: p.onSoft),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Text('Appearance', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
                const ThemePicker(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        EnterMotion(
          delay: const Duration(milliseconds: 220),
          child: SurfaceCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: p.soft, shape: BoxShape.circle),
                  child: Icon(Icons.shield_outlined, size: 22, color: p.onSoft),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your photo stays private.', style: TextStyle(fontWeight: FontWeight.w800)),
                      SizedBox(height: 8),
                      Text(
                        'It is only used for your profile and check-in proof. Need account '
                        'help or want your data removed? Contact your admin.',
                        style: TextStyle(fontSize: 12, height: 1.7),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const EnterMotion(delay: Duration(milliseconds: 280), child: LogoutButton()),
        const SizedBox(height: 22),
        Center(
          child: Text(
            'Fiday  /  made for your workday',
            style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}
