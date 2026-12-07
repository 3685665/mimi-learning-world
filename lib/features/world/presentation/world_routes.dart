import 'package:flutter/material.dart';

import '../../../core/accessibility/settings_scope.dart';
import '../../../core/theme/app_motion.dart';
import '../../../shared/navigation/play_screen_audio.dart';

Route<T> worldRoute<T extends Object?>(
  BuildContext context,
  Widget page,
) {
  final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
  return PageRouteBuilder<T>(
    pageBuilder: (_, _, _) => PlayRouteShell(child: page),
    transitionDuration: motion.isQuiet
        ? Duration.zero
        : const Duration(milliseconds: 420),
    reverseTransitionDuration: motion.isQuiet
        ? Duration.zero
        : const Duration(milliseconds: 260),
    transitionsBuilder: (context, animation, secondary, child) {
      if (motion.isQuiet) {
        return child;
      }
      final fade = CurvedAnimation(
        parent: animation,
        curve: const Interval(0, 0.6, curve: Curves.easeOut),
        reverseCurve: Curves.easeInCubic,
      );
      final spring = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: fade,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.06),
            end: Offset.zero,
          ).animate(spring),
          child: child,
        ),
      );
    },
  );
}
