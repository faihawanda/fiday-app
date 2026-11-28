import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';

class PhotoDialog extends ConsumerWidget {
  const PhotoDialog({super.key, required this.id});
  final String id;
  @override
  Widget build(BuildContext context, WidgetRef ref) => AlertDialog(
    title: const Text('Proof of attendance'),
    content: ref
        .watch(photoProvider(id))
        .when(
          data: (bytes) => ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.memory(bytes, fit: BoxFit.contain),
          ),
          loading: () =>
              const SizedBox(height: 150, child: Center(child: CircularProgressIndicator())),
          error: (_, _) => const Text('The photo could not be loaded.'),
        ),
    actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
  );
}
