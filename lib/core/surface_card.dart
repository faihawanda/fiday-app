import 'package:flutter/material.dart';

import 'theme.dart';

/// Kartu putih bersih: sudut besar, garis tipis, bayangan lembut (light mode).
class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    super.key,
    required this.child,
    this.padding = 22,
    this.tint,
    this.radius = 28,
  });
  final Widget child;
  final double padding;
  final Color? tint;
  final double radius;
  @override
  Widget build(BuildContext context) {
    final p = KlockPalette.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: tint ?? p.card,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: p.hairline),
        boxShadow: dark
            ? const []
            : [
                BoxShadow(
                  color: const Color(0xFF1D2254).withValues(alpha: .06),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
      ),
      child: child,
    );
  }
}
