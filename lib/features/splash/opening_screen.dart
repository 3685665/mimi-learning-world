import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/theme/app_motion.dart';
import '../world/data/world_backgrounds.dart';
import '../world/presentation/widgets/market_scene_backdrop.dart';
import 'intro_video_screen.dart';
import 'menu_sky_handoff.dart';
import 'splash_screen.dart';
import 'unified_menu_sky.dart';

/// Opening MP4 → animated title card → home menu.
class OpeningScreen extends StatefulWidget {
  const OpeningScreen({super.key});

  @override
  State<OpeningScreen> createState() => _OpeningScreenState();
}

enum _OpeningPhase { video, brand, home }

class _OpeningScreenState extends State<OpeningScreen>
    with TickerProviderStateMixin {
  _OpeningPhase _phase = _OpeningPhase.video;
  MenuSkyController? _menuSky;
  var _menuSkyReady = false;
  var _showHome = false;

  bool _skipVideoLayer() {
    return WidgetsBinding.instance.runtimeType.toString().contains('Test');
  }

  Duration _handoffDuration(AppMotion motion) {
    return motion.handoff == Duration.zero
        ? const Duration(milliseconds: 320)
        : motion.handoff + const Duration(milliseconds: 420);
  }

  @override
  void dispose() {
    _menuSky?.dispose();
    super.dispose();
  }

  void _ensureMenuSky(AppMotion motion) {
    if (_menuSkyReady) {
      return;
    }
    _menuSkyReady = true;
    _menuSky = MenuSkyController(vsync: this, quiet: motion.isQuiet);
  }

  void _onVideoFinished() {
    if (!mounted || _phase != _OpeningPhase.video) {
      return;
    }
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    _ensureMenuSky(motion);
    _menuSky?.resetBrandEntrance(quiet: motion.isQuiet);
    setState(() => _phase = _OpeningPhase.brand);
  }

  void _onStartPressed() {
    if (!mounted) {
      return;
    }
    setState(() {
      _showHome = true;
      _phase = _OpeningPhase.home;
    });
  }

  Widget _phaseChild(AppMotion motion) {
    switch (_phase) {
      case _OpeningPhase.video:
        return IntroVideoScreen(
          key: const ValueKey('intro-video'),
          onFinished: _onVideoFinished,
        );
      case _OpeningPhase.brand:
      case _OpeningPhase.home:
        return MenuSkyHandoff(
          key: const ValueKey('opening-menu'),
          motion: motion,
          menuSky: _menuSky!,
          showHome: _showHome,
          onStartPressed: _onStartPressed,
          onMenuHome: () {
            if (!mounted) {
              return;
            }
            setState(() {
              _showHome = false;
              _phase = _OpeningPhase.brand;
            });
            _menuSky?.resetBrandEntrance(quiet: motion.isQuiet);
          },
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_skipVideoLayer()) {
      return const SplashScreen();
    }

    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    final duration = _handoffDuration(motion);

    _ensureMenuSky(motion);

    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
      children: [
        if (_phase == _OpeningPhase.video)
          MarketSceneBackdrop(
            kind: MarketBackdropKind.start,
            motion: motion,
          ),
        AnimatedSwitcher(
          duration: duration,
          switchInCurve: Curves.easeOutBack,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) {
            final key = child.key;
            return _OpeningHandoffTransition(
              animation: animation,
              isVideo: key == const ValueKey('intro-video'),
              isHome: false,
              isBrand: key == const ValueKey('opening-menu'),
              quiet: motion.isQuiet,
              child: child,
            );
          },
          layoutBuilder: (currentChild, previousChildren) {
            return Stack(
              fit: StackFit.expand,
              alignment: Alignment.center,
              children: [
                ...previousChildren,
                ?currentChild,
              ],
            );
          },
          child: _phaseChild(motion),
        ),
      ],
    );
  }
}

class _OpeningHandoffTransition extends StatelessWidget {
  const _OpeningHandoffTransition({
    required this.animation,
    required this.isVideo,
    required this.isHome,
    required this.isBrand,
    required this.quiet,
    required this.child,
  });

  final Animation<double> animation;
  final bool isVideo;
  final bool isHome;
  final bool isBrand;
  final bool quiet;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (quiet) {
      return FadeTransition(opacity: animation, child: child);
    }

    if (isVideo) {
      return FadeTransition(opacity: animation, child: child);
    }

    if (isBrand) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutBack,
      );
      final scale = Tween<double>(begin: 0.86, end: 1).animate(curved);
      final slide = Tween<Offset>(
        begin: const Offset(0, 0.04),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
      );
      return FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: const Interval(0, 0.85, curve: Curves.easeOut),
        ),
        child: SlideTransition(
          position: slide,
          child: ScaleTransition(scale: scale, child: child),
        ),
      );
    }

    if (isHome) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      final slide = Tween<Offset>(
        begin: const Offset(0, 0.06),
        end: Offset.zero,
      ).animate(curved);
      return FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: Curves.easeOut,
        ),
        child: SlideTransition(position: slide, child: child),
      );
    }

    return FadeTransition(opacity: animation, child: child);
  }
}
