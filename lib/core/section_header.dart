import 'package:flutter/material.dart';

import 'theme.dart';

/// Judul bagian + badge jumlah (bulat, lavender) + tombol tambah opsional.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.count, this.onAdd, this.addLabel = 'Add'});
  final String title;
  final int? count;
  final VoidCallback? onAdd;
  final String addLabel;
  @override
  Widget build(BuildContext context) {
    final p = KlockPalette.of(context);
    return Row(
      children: [
        Flexible(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: -.6),
          ),
        ),
        if (count != null) ...[
          const SizedBox(width: 10),
          Container(
            constraints: const BoxConstraints(minWidth: 30),
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: 9),
            alignment: Alignment.center,
            decoration: BoxDecoration(color: p.soft, borderRadius: BorderRadius.circular(15)),
            child: Text(
              '$count',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: p.onSoft),
            ),
          ),
        ],
        const Spacer(),
        if (onAdd != null)
          Semantics(
            button: true,
            label: addLabel,
            excludeSemantics: true,
            child: Material(
              color: p.accent,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onAdd,
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: Icon(Icons.add_rounded, size: 24, color: ink),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
