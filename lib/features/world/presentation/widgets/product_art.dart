import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../../shared/widgets/item_illustration.dart';
import '../../../game/wooden_board.dart';
import '../../data/product_pictogram_bridge.dart';
import '../../domain/models/world_product.dart';

bool _isTeachingVisualId(String productId) =>
    productId.startsWith('color') || productId.startsWith('shape');

/// Supermarket shelf art — product PNGs first, soft floating shadow.
class ProductArt extends StatelessWidget {
  const ProductArt({
    super.key,
    required this.product,
    required this.tint,
    this.size = 72,
    this.selected = false,
    this.lifted = false,
  });

  final WorldProduct product;
  final Color tint;
  final double size;
  final bool selected;
  final bool lifted;

  static String? legacyItemId(WorldProduct product) {
    if (product.imageAsset.contains('/products/')) {
      return null;
    }
    return ProductPictogramBridge.legacyItemId(product.id);
  }

  @override
  Widget build(BuildContext context) {
    if (_isTeachingVisualId(product.id)) {
      return _FloatingVectorArt(
        itemId: product.id,
        tint: tint,
        size: size,
        selected: selected,
        lifted: lifted,
      );
    }
    return _FloatingProductImage(
      assetPath: product.imageAsset,
      pictogramItemId: product.id,
      tint: tint,
      size: size,
      selected: selected,
      lifted: lifted,
      fallbackItemId: legacyItemId(product),
    );
  }
}

class _FloatingVectorArt extends StatelessWidget {
  const _FloatingVectorArt({
    required this.itemId,
    required this.tint,
    required this.size,
    required this.selected,
    required this.lifted,
  });

  final String itemId;
  final Color tint;
  final double size;
  final bool selected;
  final bool lifted;

  @override
  Widget build(BuildContext context) {
    final blur = lifted ? 10.0 : selected ? 8.0 : 6.0;
    final dropY = lifted ? 7.0 : selected ? 5.0 : 4.0;
    final shadowAlpha = lifted ? 0.42 : selected ? 0.38 : 0.34;
    final cell = MatchArtMetrics.cellExtent(size);
    final art = CustomPaint(
      size: Size.square(size),
      painter: ItemPainter(itemId: itemId, outlined: false),
    );

    return SizedBox(
      width: cell,
      height: cell,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Transform.translate(
            offset: Offset(0, dropY),
            child: ImageFiltered(
              imageFilter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  WoodenColors.grooveDeep.withValues(alpha: shadowAlpha),
                  BlendMode.srcIn,
                ),
                child: art,
              ),
            ),
          ),
          if (selected)
            DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: tint.withValues(alpha: 0.85),
                  width: 3,
                ),
              ),
              child: SizedBox(width: cell * 0.92, height: cell * 0.92),
            ),
          art,
        ],
      ),
    );
  }
}

class _FloatingProductImage extends StatelessWidget {
  const _FloatingProductImage({
    required this.assetPath,
    required this.pictogramItemId,
    required this.tint,
    required this.size,
    required this.selected,
    required this.lifted,
    this.fallbackItemId,
  });

  final String assetPath;
  final String pictogramItemId;
  final Color tint;
  final double size;
  final bool selected;
  final bool lifted;
  final String? fallbackItemId;

  @override
  Widget build(BuildContext context) {
    final blur = lifted ? 10.0 : selected ? 8.0 : 6.0;
    final dropY = lifted ? 7.0 : selected ? 5.0 : 4.0;
    final shadowAlpha = lifted ? 0.42 : selected ? 0.38 : 0.34;
    final cell = MatchArtMetrics.cellExtent(size);
    final art = _ProductImage(
      assetPath: assetPath,
      pictogramItemId: pictogramItemId,
      size: size,
      tint: tint,
      fallbackItemId: fallbackItemId,
    );

    return SizedBox(
      width: cell,
      height: cell,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Transform.translate(
            offset: Offset(0, dropY),
            child: ImageFiltered(
              imageFilter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  WoodenColors.grooveDeep.withValues(alpha: shadowAlpha),
                  BlendMode.srcIn,
                ),
                child: art,
              ),
            ),
          ),
          if (selected)
            DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: tint.withValues(alpha: 0.85),
                  width: 3,
                ),
              ),
              child: SizedBox(width: cell * 0.92, height: cell * 0.92),
            ),
          art,
        ],
      ),
    );
  }
}

class _ProductImage extends StatelessWidget {
  const _ProductImage({
    required this.assetPath,
    required this.pictogramItemId,
    required this.size,
    required this.tint,
    this.fallbackItemId,
  });

  final String assetPath;
  final String pictogramItemId;
  final double size;
  final Color tint;
  final String? fallbackItemId;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
      alignment: Alignment.center,
      filterQuality: FilterQuality.high,
      errorBuilder: (context, error, stackTrace) {
        if (_isTeachingVisualId(pictogramItemId)) {
          return CustomPaint(
            size: Size.square(size),
            painter: ItemPainter(itemId: pictogramItemId, outlined: false),
          );
        }
        final legacy = fallbackItemId;
        if (legacy != null) {
          return MatchFloatingArt(
            itemId: legacy,
            size: size,
          );
        }
        return _MissingProductPlaceholder(tint: tint, size: size);
      },
    );
  }
}

class _MissingProductPlaceholder extends StatelessWidget {
  const _MissingProductPlaceholder({required this.tint, required this.size});

  final Color tint;
  final double size;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(size * 0.2),
        border: Border.all(color: Colors.white.withValues(alpha: 0.7), width: 2),
      ),
      child: Center(
        child: Icon(
          Icons.image_outlined,
          size: size * 0.36,
          color: tint.withValues(alpha: 0.75),
        ),
      ),
    );
  }
}
