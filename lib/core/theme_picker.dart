import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'theme.dart';
import 'theme_provider.dart';

class ThemePicker extends ConsumerWidget {
  const ThemePicker({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(themeProvider).asData?.value ?? ThemeMode.system;
    final scheme = Theme.of(context).colorScheme;
    final p = KlockPalette.of(context);
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: p.cardSoft,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final mode in [ThemeMode.light, ThemeMode.system, ThemeMode.dark])
            Tooltip(
              message: _label(mode),
              child: Semantics(
                button: true,
                selected: selected == mode,
                label: _label(mode),
                child: InkWell(
                  borderRadius: BorderRadius.circular(24),
                  onTap: () async {
                    try {
                      await ref.read(themeProvider.notifier).setMode(mode);
                    } catch (_) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Appearance was not saved. Please try again.')),
                        );
                      }
                    }
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 280),
                    curve: Curves.easeOutCubic,
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: selected == mode ? p.cta : Colors.transparent,
                    ),
                    child: AnimatedRotation(
                      turns: selected == mode ? 0 : -.08,
                      duration: const Duration(milliseconds: 350),
                      child: Icon(
                        _icon(mode),
                        size: 19,
                        color: selected == mode ? p.onCta : scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _label(ThemeMode mode) => switch (mode) {
    ThemeMode.system => 'Follow phone',
    ThemeMode.light => 'Light',
    ThemeMode.dark => 'Dark',
  };
  IconData _icon(ThemeMode mode) => switch (mode) {
    ThemeMode.system => Icons.phone_android_rounded,
    ThemeMode.light => Icons.wb_sunny_outlined,
    ThemeMode.dark => Icons.nightlight_outlined,
  };
}
