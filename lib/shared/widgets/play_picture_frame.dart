import 'package:flutter/material.dart';

import '../../core/theme/app_surfaces.dart';

/// Soft mat around a square play picture — shared by explore, colour, and puzzle.
class PlayPictureFrame extends StatelessWidget {
  const PlayPictureFrame({
    super.key,
    required this.tint,
    required this.child,
    this.width,
    this.height,
    this.cornerRadius = 20,
    this.frameInset = 6,
  });

  final Color tint;
  final Widget child;
  final double? width;
  final double? height;
  final double cornerRadius;
  final double frameInset;

  @override
  Widget build(BuildContext context) {
    final outerRadius = cornerRadius + frameInset;
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: AppSurfaces.pictureFrame(
          tint: tint,
          outerRadius: outerRadius,
        ),
        child: Padding(
          padding: EdgeInsets.all(frameInset),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(cornerRadius),
            child: ColoredBox(
              color: AppSurfaces.pictureWell,
              child: Center(child: child),
            ),
          ),
        ),
      ),
    );
  }
}
