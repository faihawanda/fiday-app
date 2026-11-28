import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme.dart';
import 'core/atmosphere.dart';
import 'core/mascot.dart';
import 'core/theme_provider.dart';
import 'features/auth/auth_providers.dart';
import 'features/auth/login_page.dart';
import 'features/attendance/presentation/shell.dart';

class KlockApp extends ConsumerWidget {
  const KlockApp({super.key, this.startupError});
  final Object? startupError;

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp(
    title: 'Fiday',
    builder: (_, child) => Atmosphere(child: child!),
    debugShowCheckedModeBanner: false,
    theme: buildTheme(Brightness.light),
    darkTheme: buildTheme(Brightness.dark),
    themeMode: ref.watch(themeProvider).asData?.value ?? ThemeMode.system,
    home: startupError != null
        ? const Scaffold(
            body: Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text(
                  'Firebase is not connected. Finish TODO-F01; see docs/BRIEF-SISWA.pdf.',
                ),
              ),
            ),
          )
        : ref
              .watch(sessionProvider)
              .when(
                loading: () => const Scaffold(
                  body: Center(child: Mascot(size: 96, mood: MascotMood.watching)),
                ),
                error: (_, _) => const Scaffold(
                  body: Center(child: Text('Could not read your session. Please restart the app.')),
                ),
                data: (signedIn) => signedIn ? const AppShell() : const LoginPage(),
              ),
  );
}
