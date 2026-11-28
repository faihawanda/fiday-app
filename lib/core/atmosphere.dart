import 'package:flutter/material.dart';

import 'theme.dart';

/// Latar polos yang bersih (menggantikan glow + grain lama).
class Atmosphere extends StatelessWidget {
  const Atmosphere({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 350),
    curve: Curves.easeOut,
    color: KlockPalette.of(context).bg,
    child: child,
  );
}
