import 'package:flutter/material.dart';

import '../../core/theme/app_motion.dart';
import '../home/home_menu_scenery.dart';
import '../world/presentation/widgets/market_scene_backdrop.dart';
import '../world/data/world_backgrounds.dart';

/// Drives the single start→home sky handoff (enter + rise exit).
class MenuSkyController {
  MenuSkyController({required TickerProvider vsync, required bool quiet})
      : enter = AnimationController(
          vsync: vsync,
          duration: quiet ? Duration.zero : const Duration(milliseconds: 1500),
        ),
        exit = AnimationController(
          vsync: vsync,
          duration: quiet ? Duration.zero : const Duration(milliseconds: 2600),
        ) {
    if (quiet) {
      enter.value = 1;
    }
  }

  final AnimationController enter;
  final AnimationController exit;
  var leaving = false;

  static const cheerSplit = 0.28;

  static double cheerT(double leaveRaw, bool leaving) {
    if (!leaving || leaveRaw <= 0) {
      return 0;
    }
    if (leaveRaw >= cheerSplit) {
      return 1;
    }
    return Curves.easeOutBack.transform(leaveRaw / cheerSplit);
  }

  static double riseT(double leaveRaw, bool leaving) {
    if (!leaving || leaveRaw <= cheerSplit) {
      return 0;
    }
    return Curves.easeInOutSine.transform(
      ((leaveRaw - cheerSplit) / (1 - cheerSplit)).clamp(0.0, 1.0),
    );
  }

  /// Home menu (play modes) fades in during the second half of the start exit.
  static double homeRevealT(double leaveRaw, bool leaving) {
    if (!leaving) {
      return 0;
    }
    if (leaveRaw >= 1) {
      return 1;
    }
    return Curves.easeOutCubic.transform(
      ((leaveRaw - 0.42) / 0.58).clamp(0.0, 1.0),
    );
  }

  static double enterWindow(
    Animation<double> enter,
    double start,
    double end, [
    Curve curve = Curves.easeOutCubic,
  ]) {
    final v = enter.value;
    if (v <= start) {
      return 0;
    }
    if (v >= end) {
      return 1;
    }
    return curve.transform(((v - start) / (end - start)).clamp(0.0, 1.0));
  }

  void resetBrandEntrance({required bool quiet}) {
    leaving = false;
    exit.value = 0;
    enter.value = quiet ? 1 : 0;
    if (!quiet) {
      enter.forward();
    }
  }

  Future<void> runExit() async {
    leaving = true;
    await exit.forward();
  }

  void dispose() {
    enter.dispose();
    exit.dispose();
  }
}

/// One sky stack: the habitat menu's sweet meadow stays underneath, and the
/// start meadow fades fully away so that sky is what the child sees at home.
class UnifiedMenuSky extends StatelessWidget {
  const UnifiedMenuSky({
    super.key,
    required this.motion,
    required this.controller,
    this.showStartMeadow = true,
  });

  final AppMotion motion;
  final MenuSkyController controller;

  /// Start hills/meadow layer (hidden after exit unless [MenuSkyController.leaving]).
  final bool showStartMeadow;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([controller.enter, controller.exit]),
      builder: (context, _) {
        final leaveRaw = controller.exit.value;
        final rise = MenuSkyController.riseT(leaveRaw, controller.leaving);
        final skyIn = MenuSkyController.enterWindow(controller.enter, 0, 0.35);
        final meadowVisible = showStartMeadow || controller.leaving;
        final startOpacity = meadowVisible
            ? (skyIn * (controller.leaving ? (1 - rise * 0.92) : 1.0))
                .clamp(0.0, 1.0)
            : 0.0;
        final onStartCover =
            meadowVisible && !controller.leaving && startOpacity > 0.92;
        final showHomeUnderlay = !onStartCover || controller.leaving;

        return Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.none,
          children: [
            if (showHomeUnderlay)
              HomeMenuPlateBackdrop(motion: motion)
            else if (startOpacity > 0.01)
              const ColoredBox(color: HomeMenuPlateBackdrop.baseColor),
            if (startOpacity > 0.01)
              Opacity(
                opacity: startOpacity,
                child: MarketSceneBackdrop(
                  kind: MarketBackdropKind.start,
                  motion: motion,
                  clear: true,
                ),
              ),
          ],
        );
      },
    );
  }
}
