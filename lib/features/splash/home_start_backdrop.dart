import 'package:flutter/material.dart';

import '../../core/theme/app_motion.dart';
import '../home/home_menu_scenery.dart';
import 'home_start_cover.dart';
import 'unified_menu_sky.dart';

/// Unified start cast — cozy home world watercolor plate.
class HomeStartBackdrop extends StatelessWidget {
  const HomeStartBackdrop({
    super.key,
    required this.motion,
    required this.controller,
  });

  final AppMotion motion;
  final MenuSkyController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([controller.enter, controller.exit]),
      builder: (context, _) {
        final plateIn = MenuSkyController.enterWindow(
          controller.enter,
          0,
          0.55,
          Curves.easeOutCubic,
        );
        final quiet = motion.isQuiet;

        return LayoutBuilder(
          builder: (context, constraints) {
            final screen = Size(constraints.maxWidth, constraints.maxHeight);
            final plate = HomeStartCover.plateLayout(screen);
            final lift = quiet ? 0.0 : (1 - plateIn) * 18;

            return Stack(
              fit: StackFit.expand,
              clipBehavior: Clip.hardEdge,
              children: [
                if (plate.letterboxed)
                  const ColoredBox(color: HomeMenuPlateBackdrop.baseColor),
                Positioned.fromRect(
                  rect: plate.rect,
                  child: Opacity(
                    opacity: plateIn.clamp(0.0, 1.0),
                    child: Transform.translate(
                      offset: Offset(0, lift),
                      child: Transform.scale(
                        scale: 0.96 + 0.04 * plateIn,
                        alignment: Alignment.center,
                        child: Image.asset(
                          HomeStartCover.cast,
                          fit: BoxFit.fill,
                          filterQuality: FilterQuality.high,
                        ),
                      ),
                    ),
                  ),
                ),
                if (plateIn > 0.05)
                  IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: const Alignment(0, -0.2),
                          radius: 1.1,
                          colors: [
                            const Color(0xFFFFE8C8)
                                .withValues(alpha: 0.22 * plateIn),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }
}
