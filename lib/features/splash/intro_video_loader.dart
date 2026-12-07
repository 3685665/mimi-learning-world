import 'package:flutter/foundation.dart';
import 'package:video_player/video_player.dart';

import 'intro_video_screen.dart';

/// Mobile/desktop use the asset bundle; Chrome streams from `web/video/`.
/// After replacing `assets/video/opening.mp4`, run `python tool/sync_web_intro_video.py`.
Future<VideoPlayerController> createIntroVideoController() async {
  if (kIsWeb) {
    final urls = [
      Uri.base.resolve('video/opening.mp4'),
      Uri.base.resolve('assets/video/opening.mp4'),
      Uri.base.resolve('assets/assets/video/opening.mp4'),
    ];
    for (final uri in urls) {
      try {
        final controller = VideoPlayerController.networkUrl(uri);
        await controller.initialize().timeout(const Duration(seconds: 20));
        if (kDebugMode) {
          debugPrint('Intro video loaded from $uri');
        }
        return controller;
      } catch (error) {
        if (kDebugMode) {
          debugPrint('Intro video URL failed ($uri): $error');
        }
      }
    }
  }

  final controller = VideoPlayerController.asset(IntroVideoScreen.assetPath);
  await controller.initialize().timeout(const Duration(seconds: 20));
  return controller;
}
