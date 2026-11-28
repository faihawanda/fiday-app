import 'package:flutter/material.dart';

/// Fade + naik pelan saat pertama tampil. `delay` untuk efek bertahap.
/// Otomatis mati kalau perangkat mengaktifkan "reduce motion".
class EnterMotion extends StatelessWidget {
  const EnterMotion({super.key, required this.child, this.delay = Duration.zero});
  final Widget child;
  final Duration delay;
  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    const base = 550;
    final wait = delay.inMilliseconds;
    final total = base + wait;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(wait / total, 1, curve: Curves.easeOutCubic),
      builder: (_, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(offset: Offset(0, 18 * (1 - value)), child: child),
      ),
      child: child,
    );
  }
}
