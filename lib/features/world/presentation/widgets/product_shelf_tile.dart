import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../domain/models/world_product.dart';
import 'product_art.dart';

/// Tappable shelf item: the pictogram on a soft translucent plate.
///
/// The plate matters over the painted store scenes — it marks the whole tap
/// target and keeps the real choices apart from the produce in the backdrop.
class ProductShelfTile extends StatelessWidget {
  const ProductShelfTile({
    super.key,
    required this.product,
    required this.tint,
    required this.onTap,
    this.selected = false,
    this.dimmed = false,
    this.shaking = false,
    this.shakeAnimation,
    this.trailing,
    this.artSize = 72,
  });

  final WorldProduct product;
  final Color tint;
  final VoidCallback? onTap;
  final bool selected;
  final bool dimmed;
  final bool shaking;
  final Animation<double>? shakeAnimation;
  final Widget? trailing;
  final double artSize;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular((artSize * 0.28).clamp(16.0, 28.0));
    Widget child = Opacity(
      opacity: dimmed ? 0.38 : 1,
      child: Center(
        child: Material(
          color: Colors.white.withValues(alpha: selected ? 0.78 : 0.58),
          borderRadius: radius,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      ProductArt(
                        product: product,
                        tint: tint,
                        size: artSize,
                        selected: selected,
                      ),
                      if (selected)
                        Positioned(
                          left: -2,
                          top: -2,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: tint.withValues(alpha: 0.92),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.all(2),
                              child: Icon(
                                Icons.checklist_rounded,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (trailing != null) ...[
                    const SizedBox(height: 2),
                    trailing!,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
    if (shaking && shakeAnimation != null) {
      child = AnimatedBuilder(
        animation: shakeAnimation!,
        builder: (context, child) {
          final t = math.sin(shakeAnimation!.value * math.pi * 4) * 6;
          return Transform.translate(offset: Offset(t, 0), child: child);
        },
        child: child,
      );
    }
    return child;
  }
}
