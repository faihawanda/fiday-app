import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/camera_service.dart';
import '../../../core/notice_banner.dart';

import 'providers.dart';
import 'widgets/photo_preview.dart';
import 'widgets/capture_intro.dart';

class CapturePage extends ConsumerStatefulWidget {
  const CapturePage({super.key});
  @override
  ConsumerState<CapturePage> createState() => _CapturePageState();
}

class _CapturePageState extends ConsumerState<CapturePage> {
  Uint8List? photo;
  bool busy = false;
  String? error;
  Future<void> capture() async {
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final bytes = await CameraService.capture(context);
      if (bytes == null) return;
      if (mounted) setState(() => photo = bytes);
    } catch (_) {
      if (mounted) {
        setState(
          () =>
              error = 'Camera failed or the photo is over 100 KB. Check camera permission and try again.',
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> submit() async {
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await ref.read(repositoryProvider).submit(photo!);
      if (!mounted) return;
      Navigator.pop(context);
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('You are checked in! Your attendance is saved.')));
    } catch (_) {
      if (mounted) {
        setState(
          () => error = 'Could not save. Check your connection and make sure you have not checked in today.',
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !busy,
    child: Scaffold(
      appBar: AppBar(title: const Text('Check in')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const CaptureIntro(),
            PhotoPreview(photo: photo),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: busy ? null : capture,
              icon: const Icon(Icons.camera_alt_outlined),
              label: Text(photo == null ? 'Open camera' : 'Retake'),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: busy || photo == null ? null : submit,
              child: Text(busy ? 'Processing…' : 'Submit check-in'),
            ),
            if (error != null)
              Padding(
                padding: const EdgeInsets.only(top: 18),
                child: NoticeBanner(error!),
              ),
          ],
        ),
      ),
    ),
  );
}
