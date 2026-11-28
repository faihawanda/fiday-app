import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../attendance/data/camera_service.dart';
import '../../../core/theme.dart';
import '../profile_repository.dart';

class ProfilePhoto extends ConsumerStatefulWidget {
  const ProfilePhoto({super.key});
  @override
  ConsumerState<ProfilePhoto> createState() => _ProfilePhotoState();
}

class _ProfilePhotoState extends ConsumerState<ProfilePhoto> {
  bool busy = false;
  Future<void> change() async {
    setState(() => busy = true);
    try {
      final photo = await CameraService.capture(context);
      if (photo == null || !mounted) return;
      final save = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Use this photo?'),
          content: ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.memory(photo)),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
            TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Save')),
          ],
        ),
      );
      if (save != true || !mounted) return;
      await ref.read(profileRepositoryProvider).save(photo);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile photo was not saved. Check your connection and try again.'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final avatar = ref.watch(avatarProvider);
    final bytes = avatar.asData?.value;
    final palette = KlockPalette.of(context);
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(color: palette.blue, shape: BoxShape.circle),
          child: CircleAvatar(
            radius: 46,
            backgroundColor: palette.soft,
            backgroundImage: bytes == null ? null : MemoryImage(bytes),
            child: bytes == null
                ? Icon(Icons.person_rounded, size: 44, color: palette.onSoft)
                : null,
          ),
        ),
        const SizedBox(height: 10),
        TextButton.icon(
          style: TextButton.styleFrom(
            backgroundColor: palette.cardSoft,
            foregroundColor: Theme.of(context).colorScheme.onSurface,
            minimumSize: const Size(0, 40),
            padding: const EdgeInsets.symmetric(horizontal: 16),
          ),
          onPressed: busy || avatar.isLoading ? null : change,
          icon: const Icon(Icons.photo_camera_rounded, size: 18),
          label: Text(busy ? 'Saving…' : 'Change photo'),
        ),
        if (avatar.hasError)
          TextButton(
            onPressed: () => ref.invalidate(avatarProvider),
            child: const Text('Photo failed to load · Retry'),
          ),
      ],
    );
  }
}
