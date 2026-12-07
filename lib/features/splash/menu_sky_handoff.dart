import 'package:flutter/material.dart';

import '../home/home_screen.dart';
import 'play_start_screen.dart';
import 'unified_menu_sky.dart';
import '../../core/theme/app_motion.dart';

/// Start UI + home menu on one uninterrupted [UnifiedMenuSky] stack.
class MenuSkyHandoff extends StatelessWidget {
  const MenuSkyHandoff({
    super.key,
    required this.motion,
    required this.menuSky,
    required this.showHome,
    required this.onStartPressed,
    this.onMenuHome,
  });

  final AppMotion motion;
  final MenuSkyController menuSky;
  final bool showHome;
  final VoidCallback onStartPressed;
  final VoidCallback? onMenuHome;

  @override
  Widget build(BuildContext context) {
    final leaving = menuSky.leaving;

    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
      children: [
        UnifiedMenuSky(
          motion: motion,
          controller: menuSky,
          showStartMeadow: !showHome || leaving,
        ),
        AnimatedBuilder(
          animation: menuSky.exit,
          builder: (context, _) {
            final reveal = showHome
                ? (leaving
                    ? MenuSkyController.homeRevealT(menuSky.exit.value, true)
                    : 1.0)
                : 0.0;
            if (reveal <= 0.01) {
              return const SizedBox.shrink();
            }
            return Opacity(
              opacity: reveal.clamp(0.0, 1.0),
              child: Transform.translate(
                offset: Offset(0, (1 - reveal) * 32),
                child: Transform.scale(
                  scale: 0.94 + reveal * 0.06,
                  alignment: Alignment.center,
                  child: HomeScreen(
                    includeBackdrop: false,
                    onReturnToStart: onMenuHome,
                  ),
                ),
              ),
            );
          },
        ),
        if (!showHome || (leaving && menuSky.exit.value < 0.995))
          IgnorePointer(
            // Exit animation may still be visible; home must stay tappable.
            ignoring: showHome,
            child: PlayStartScreen(
              motion: motion,
              sky: menuSky,
              embedSky: false,
              onPlay: onStartPressed,
            ),
          ),
      ],
    );
  }
}
