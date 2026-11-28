import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'login_header.dart';
import 'login_fields.dart';
import 'auth_repository.dart';
import '../../core/surface_card.dart';
import '../../core/enter_motion.dart';
import '../../core/mascot.dart';
import '../../core/notice_banner.dart';
import '../../core/pill_button.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});
  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final email = TextEditingController(), password = TextEditingController();
  bool busy = false;
  String? error;
  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  Future<void> login() async {
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await ref.read(authRepositoryProvider).signIn(email.text.trim(), password.text);
    } on FirebaseAuthException {
      if (mounted) setState(() => error = 'Sign-in failed. Check your account and connection.');
    } catch (_) {
      if (mounted) setState(() => error = 'Could not sign in. Please try again.');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EnterMotion(
                  child: LoginHeader(
                    mood: busy
                        ? MascotMood.watching
                        : error != null
                        ? MascotMood.confused
                        : MascotMood.friendly,
                  ),
                ),
                EnterMotion(
                  delay: const Duration(milliseconds: 120),
                  child: SurfaceCard(
                    padding: 14,
                    child: LoginFields(email: email, password: password),
                  ),
                ),
                const SizedBox(height: 20),
                if (error != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: NoticeBanner(error!),
                  ),
                EnterMotion(
                  delay: const Duration(milliseconds: 220),
                  child: PillButton(
                    onPressed: busy ? null : login,
                    busy: busy,
                    label: busy ? 'Connecting…' : 'Sign in',
                  ),
                ),
                const SizedBox(height: 18),
                Center(
                  child: Text(
                    'Need an account? Ask your admin.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
