import 'package:flutter/material.dart';

class LoginFields extends StatefulWidget {
  const LoginFields({super.key, required this.email, required this.password});
  final TextEditingController email, password;
  @override
  State<LoginFields> createState() => _LoginFieldsState();
}

class _LoginFieldsState extends State<LoginFields> {
  bool hidden = true;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      TextField(
        controller: widget.email,
        keyboardType: TextInputType.emailAddress,
        autocorrect: false,
        autofillHints: const [AutofillHints.email],
        decoration: const InputDecoration(
          labelText: 'Work email',
          prefixIcon: Icon(Icons.alternate_email_rounded),
        ),
      ),
      const SizedBox(height: 12),
      TextField(
        controller: widget.password,
        obscureText: hidden,
        autocorrect: false,
        enableSuggestions: false,
        autofillHints: const [AutofillHints.password],
        decoration: InputDecoration(
          labelText: 'Password',
          prefixIcon: const Icon(Icons.lock_outline_rounded),
          suffixIcon: IconButton(
            tooltip: hidden ? 'Show password' : 'Hide password',
            onPressed: () => setState(() => hidden = !hidden),
            icon: Icon(hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined),
          ),
        ),
      ),
    ],
  );
}
