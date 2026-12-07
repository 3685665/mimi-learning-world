import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../core/theme/app_surfaces.dart';

/// Fills the stage with the clip (cover crop, no letterbox bars).
///
/// For the opening MP4, use 16:9 landscape to match the app orientation.
class CoverVideoPlayer extends StatelessWidget {
  const CoverVideoPlayer({
    super.key,
    required this.controller,
    this.alignment = Alignment.center,
  });

  final VideoPlayerController controller;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: ColoredBox(
        color: AppSurfaces.openingLetterbox,
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            if (!controller.value.isInitialized) {
              return const SizedBox.expand();
            }
            final size = controller.value.size;
            final vw = size.width > 0 ? size.width : 16.0;
            final vh = size.height > 0 ? size.height : 9.0;
            return LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth <= 0 || constraints.maxHeight <= 0) {
                  return const SizedBox.shrink();
                }
                return SizedBox(
                  width: constraints.maxWidth,
                  height: constraints.maxHeight,
                  child: FittedBox(
                    fit: BoxFit.cover,
                    alignment: alignment,
                    clipBehavior: Clip.hardEdge,
                    child: SizedBox(
                      width: vw,
                      height: vh,
                      child: VideoPlayer(controller),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
