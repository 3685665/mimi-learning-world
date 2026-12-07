import 'package:flutter/material.dart';

/// Renders bundled PNG/JPEG art with near-black pixels treated as transparent.
///
/// Product pipeline may still ship #000000 backdrops; this keeps shelves readable
/// until every asset is a true alpha PNG.
class ChromaKeyAssetImage extends StatelessWidget {
  const ChromaKeyAssetImage({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.filterQuality = FilterQuality.high,
    this.errorBuilder,
  });

  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;
  final FilterQuality filterQuality;
  final ImageErrorWidgetBuilder? errorBuilder;

  /// Luminance below this (0–1) becomes fully transparent.
  static const keyThreshold = 0.08;

  static const _keyMatrix = <double>[
    1,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    -1 / 3,
    -1 / 3,
    -1 / 3,
    0,
    255 * keyThreshold,
  ];

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      filterQuality: filterQuality,
      errorBuilder: errorBuilder,
    );
    return ColorFiltered(
      colorFilter: const ColorFilter.matrix(_keyMatrix),
      child: image,
    );
  }
}
