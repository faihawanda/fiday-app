import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../../core/mascot.dart';
import '../../../../core/surface_card.dart';
import '../../../../core/theme.dart';

class PhotoPreview extends StatelessWidget {
  const PhotoPreview({super.key, this.photo});
  final Uint8List? photo;
  @override
  Widget build(BuildContext context) {
    final p = KlockPalette.of(context);
    return SurfaceCard(
      padding: 8,
      radius: 32,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: AspectRatio(
          aspectRatio: 3 / 4,
          child: photo != null
              ? Image.memory(photo!, fit: BoxFit.cover)
              : Container(
                  color: p.soft,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Mascot(size: 96, mood: MascotMood.watching),
                      const SizedBox(height: 14),
                      Text(
                        'Your check-in photo',
                        style: TextStyle(fontWeight: FontWeight.w700, color: p.onSoft),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
