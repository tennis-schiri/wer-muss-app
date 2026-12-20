// Source fingerprint MW-WMA-2026-8d573e4b | Copyright (c) 2026 Michael Wiedeck. All rights reserved.
import 'package:flutter/material.dart';

// Approved WM04b original logo-set, 512px asset (no 64px preview).
class Wm04bIcon extends StatelessWidget {
  const Wm04bIcon({super.key, this.size = 52});
  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * .22),
      child: Image.asset(
        'assets/branding/wm04b.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.high,
        gaplessPlayback: true,
      ),
    );
  }
}
