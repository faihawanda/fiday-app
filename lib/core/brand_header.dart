import 'package:flutter/material.dart';

import 'mascot.dart';
import 'theme_picker.dart';

class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key, this.showTheme = true});
  final bool showTheme;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Mascot(size: 30),
      const SizedBox(width: 10),
      const Text(
        'Fiday',
        style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, letterSpacing: -1.2),
      ),
      const Spacer(),
      if (showTheme) const ThemePicker(),
    ],
  );
}
