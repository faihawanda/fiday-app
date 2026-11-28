import 'package:flutter/material.dart';

class CaptureIntro extends StatelessWidget {
  const CaptureIntro({super.key});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Photo time!',
        style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -1),
      ),
      const SizedBox(height: 10),
      Text(
        'Make sure your face is clearly visible and review the photo before sending. '
        'Your check-in time is set when the server receives it, not when the photo is taken.',
        style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, height: 1.6),
      ),
      const SizedBox(height: 24),
    ],
  );
}
