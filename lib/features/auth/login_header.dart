import 'package:flutter/material.dart';

import '../../core/brand_header.dart';
import '../../core/mascot.dart';
import '../../core/surface_card.dart';
import '../../core/theme.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key, this.mood = MascotMood.friendly});
  final MascotMood mood;
  @override
  Widget build(BuildContext context) {
    final p = KlockPalette.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BrandHeader(showTheme: false),
        const SizedBox(height: 28),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(text: 'Take charge\nof your '),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(color: p.accent, shape: BoxShape.circle),
                        child: Icon(Icons.bolt_rounded, size: 21, color: ink),
                      ),
                    ),
                    const TextSpan(text: ' day'),
                  ],
                ),
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                  letterSpacing: -1.6,
                  color: scheme.onSurface,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 92,
              height: 104,
              decoration: BoxDecoration(
                color: p.soft,
                borderRadius: BorderRadius.circular(30),
              ),
              alignment: Alignment.bottomCenter,
              padding: const EdgeInsets.only(bottom: 8),
              child: Mascot(size: 70, mood: mood),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          'Check in with one photo and keep your reminders in one place.',
          style: TextStyle(color: scheme.onSurfaceVariant, height: 1.6),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(child: _stat(context, '07:00', 'Work starts · WIB', p.green)),
            const SizedBox(width: 12),
            Expanded(child: _stat(context, '1 photo', 'to check in', p.blue)),
          ],
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _stat(BuildContext context, String value, String label, Color accent) {
    final scheme = Theme.of(context).colorScheme;
    return SurfaceCard(
      padding: 16,
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 26,
            height: 6,
            decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(3)),
          ),
          const SizedBox(height: 14),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: -.8),
            ),
          ),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}
