import 'package:flutter/material.dart';

import '../../app/theme/mimi_colors.dart';

class CatalogImage extends StatelessWidget {
  const CatalogImage({
    super.key,
    required this.assetPath,
    this.emojiFallback = '⭐',
    this.fit = BoxFit.cover,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
  });

  final String assetPath;
  final String emojiFallback;
  final BoxFit fit;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.asset(
        assetPath,
        fit: fit,
        errorBuilder: (_, __, ___) => _EmojiFallback(emoji: emojiFallback),
      ),
    );
  }
}

class _EmojiFallback extends StatelessWidget {
  const _EmojiFallback({required this.emoji});

  final String emoji;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: MimiColors.primary.withValues(alpha: 0.25),
      child: Center(
        child: Text(emoji, style: const TextStyle(fontSize: 48)),
      ),
    );
  }
}