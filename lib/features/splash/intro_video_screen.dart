import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_surfaces.dart';
import '../../shared/services/audio_service.dart';
import '../../shared/services/learn_voice.dart';
import '../../shared/widgets/cover_video_player.dart';
import '../world/data/world_backgrounds.dart';
import '../world/presentation/widgets/market_scene_backdrop.dart';
import 'intro_cinematic.dart';
import 'intro_video_loader.dart';

/// Plays landscape 16:9 `assets/video/opening.mp4` (full-bleed on our stage).
///
/// Falls back to the built-in cinematic when the file cannot load.
class IntroVideoScreen extends StatefulWidget {
  const IntroVideoScreen({super.key, required this.onFinished});

  static const assetPath = 'assets/video/opening.mp4';

  /// Landscape 16:9 export (e.g. 1920×1080) for the opening full-bleed video.
  static const expectedAspectRatio = 16 / 9;

  final VoidCallback onFinished;

  @override
  State<IntroVideoScreen> createState() => _IntroVideoScreenState();
}

enum _IntroMode { loading, video, cinematic }

class _IntroVideoScreenState extends State<IntroVideoScreen> {
  VideoPlayerController? _controller;
  _IntroMode _mode = _IntroMode.loading;
  var _finished = false;
  var _warmed = false;
  /// Chrome blocks autoplay; the child taps once to start (that gesture unlocks sound too).
  var _awaitingPlayTap = false;
  Timer? _webWatchdog;

  @override
  void initState() {
    super.initState();
    _prepare();
  }

  Future<void> _prepare() async {
    VideoPlayerController? controller;
    try {
      controller = await createIntroVideoController();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      await controller.setLooping(false);
      controller.addListener(_onVideoTick);
      setState(() {
        _controller = controller;
        _mode = _IntroMode.video;
        _awaitingPlayTap = kIsWeb;
      });
      if (kIsWeb) {
        return;
      }
      await _startPlayback();
    } catch (error, stack) {
      final failed = controller;
      if (failed != null) {
        try {
          await failed.dispose();
        } catch (_) {}
      }
      if (kDebugMode) {
        debugPrint('Intro video failed: $error\n$stack');
      }
      if (!mounted) {
        return;
      }
      setState(() => _mode = _IntroMode.cinematic);
    }
  }

  Future<void> _startPlayback() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    await controller.setVolume(settings.soundEnabled ? 1 : 0);
    try {
      await controller.play();
    } catch (error) {
      if (kDebugMode) {
        debugPrint('Intro video play() failed: $error');
      }
      if (kIsWeb) {
        setState(() => _awaitingPlayTap = true);
        return;
      }
      rethrow;
    }
    if (!mounted) {
      return;
    }
    setState(() => _awaitingPlayTap = false);
    if (kIsWeb) {
      _webWatchdog?.cancel();
      _webWatchdog = Timer(const Duration(seconds: 15), _webPlaybackCheck);
    }
  }

  Future<void> _onPlayTap() async {
    _webWatchdog?.cancel();
    await _startPlayback();
  }

  void _webPlaybackCheck() {
    if (!mounted || _finished || _mode != _IntroMode.video || _awaitingPlayTap) {
      return;
    }
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) {
      return;
    }
    final value = controller.value;
    if (value.hasError) {
      if (kDebugMode) {
        debugPrint('Intro video error: ${value.errorDescription}');
      }
      _fallbackToCinematic();
      return;
    }
    final stuck =
        !value.isPlaying &&
        !value.isBuffering &&
        value.position < const Duration(milliseconds: 500);
    if (stuck) {
      if (kDebugMode) {
        debugPrint('Intro video stalled — tap Play to retry.');
      }
      setState(() => _awaitingPlayTap = true);
    }
  }

  void _fallbackToCinematic() {
    if (_finished || !mounted) {
      return;
    }
    _webWatchdog?.cancel();
    final controller = _controller;
    if (controller != null) {
      controller.removeListener(_onVideoTick);
      controller.dispose();
    }
    setState(() {
      _controller = null;
      _mode = _IntroMode.cinematic;
      _awaitingPlayTap = false;
    });
  }

  void _onVideoTick() {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) {
      return;
    }
    final value = controller.value;
    if (value.isPlaying && value.position > Duration.zero) {
      _webWatchdog?.cancel();
    }
    if (value.position >= value.duration && value.duration > Duration.zero) {
      _finish();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_warmed) {
      return;
    }
    _warmed = true;
    final settings = SettingsScope.of(context).settings;
    LearnVoice.warmUp(settings);
    AudioHub.instance.warmUp();
  }

  @override
  void dispose() {
    _webWatchdog?.cancel();
    _controller?.removeListener(_onVideoTick);
    _controller?.dispose();
    super.dispose();
  }

  void _finish() {
    if (_finished || !mounted) {
      return;
    }
    _finished = true;
    _webWatchdog?.cancel();
    final controller = _controller;
    if (controller != null) {
      controller.removeListener(_onVideoTick);
      controller.pause();
    }
    widget.onFinished();
  }

  @override
  Widget build(BuildContext context) {
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    final controller = _controller;
    final tapSkips =
        _mode == _IntroMode.loading || _mode == _IntroMode.cinematic;

    return Scaffold(
      backgroundColor: AppSurfaces.openingLetterbox,
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (_mode == _IntroMode.cinematic)
            MarketSceneBackdrop(
              kind: MarketBackdropKind.start,
              motion: motion,
            ),
          if (_mode != _IntroMode.video)
            const ColoredBox(color: AppSurfaces.openingLetterbox),
          switch (_mode) {
            _IntroMode.loading => const _IntroVideoLoading(),
            _IntroMode.video
                when controller == null || !controller.value.isInitialized =>
              const _IntroVideoLoading(),
            _IntroMode.video => _VideoFrame(controller: controller!),
            _IntroMode.cinematic => IntroCinematic(
              motion: motion,
              onFinished: _finish,
            ),
          },
          if (_awaitingPlayTap && _mode == _IntroMode.video)
            _PlayOverlay(onPlay: _onPlayTap),
          if (tapSkips && !_awaitingPlayTap)
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _finish,
              ),
            ),
          _IntroSkipButton(onSkip: _finish),
        ],
      ),
    );
  }
}

class _IntroVideoLoading extends StatelessWidget {
  const _IntroVideoLoading();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: Color(0xFF1A1520),
      child: Center(
        child: SizedBox(
          width: 36,
          height: 36,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            color: AppColors.blush,
          ),
        ),
      ),
    );
  }
}

class _PlayOverlay extends StatelessWidget {
  const _PlayOverlay({required this.onPlay});

  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black.withValues(alpha: 0.35),
      child: Center(
        child: Semantics(
          button: true,
          label: LearnCopy.of(context, 'playIntro'),
          child: FilledButton.icon(
            key: const Key('intro-video-play'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.blush,
              foregroundColor: AppColors.ink,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
              textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            icon: const Icon(Icons.play_arrow_rounded, size: 36),
            label: Text(LearnCopy.of(context, 'playIntro')),
            onPressed: onPlay,
          ),
        ),
      ),
    );
  }
}

class _VideoFrame extends StatelessWidget {
  const _VideoFrame({required this.controller});

  final VideoPlayerController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: CoverVideoPlayer(controller: controller),
    );
  }
}

class _IntroSkipButton extends StatelessWidget {
  const _IntroSkipButton({required this.onSkip});

  final VoidCallback onSkip;

  static const _textShadow = <Shadow>[
    Shadow(color: Color(0xCC000000), blurRadius: 8, offset: Offset(0, 1)),
    Shadow(color: Color(0x99000000), blurRadius: 16),
  ];

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.viewPaddingOf(context);
    return Positioned(
      top: inset.top + 6,
      right: inset.right + 10,
      child: Semantics(
        button: true,
        label: LearnCopy.of(context, 'skipIntro'),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            key: const Key('intro-video-skip'),
            onTap: onSkip,
            borderRadius: BorderRadius.circular(8),
            splashColor: Colors.white24,
            highlightColor: Colors.white12,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Text(
                LearnCopy.of(context, 'skipIntro'),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white.withValues(alpha: 0.92),
                  fontWeight: FontWeight.w800,
                  shadows: _textShadow,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
