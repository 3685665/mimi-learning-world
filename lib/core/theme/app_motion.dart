import 'package:flutter/animation.dart';

import '../../domain/models/app_settings.dart';

class AppMotion {
  const AppMotion({
    required this.animationsEnabled,
    required this.reducedMotion,
    this.visualEffects = VisualEffectsIntensity.medium,
  });

  factory AppMotion.fromSettings(AppSettings settings) {
    return AppMotion(
      animationsEnabled: settings.animationEnabled,
      reducedMotion: settings.reducedMotion,
      visualEffects: settings.visualEffects,
    );
  }

  final bool animationsEnabled;
  final bool reducedMotion;
  final VisualEffectsIntensity visualEffects;

  bool get isQuiet => !animationsEnabled || reducedMotion;

  bool get showParticles =>
      !isQuiet && visualEffects != VisualEffectsIntensity.low;

  double get particleStrength => switch (visualEffects) {
    VisualEffectsIntensity.low => 0.35,
    VisualEffectsIntensity.medium => 1,
    VisualEffectsIntensity.high => 1.45,
  };

  int burstCount({required bool big}) {
    final base = big ? 18 : 12;
    return switch (visualEffects) {
      VisualEffectsIntensity.low => (base * 0.5).round(),
      VisualEffectsIntensity.medium => base,
      VisualEffectsIntensity.high => (base * 1.6).round(),
    };
  }

  Duration get snap =>
      isQuiet ? Duration.zero : const Duration(milliseconds: 280);

  Duration get mood =>
      isQuiet ? Duration.zero : const Duration(milliseconds: 420);

  Duration get page =>
      isQuiet ? Duration.zero : const Duration(milliseconds: 360);

  /// Splash / opening phase changes (video → brand → home).
  Duration get handoff =>
      isQuiet ? Duration.zero : const Duration(milliseconds: 680);

  Duration get pop =>
      isQuiet ? Duration.zero : const Duration(milliseconds: 620);

  Duration get land =>
      isQuiet ? Duration.zero : const Duration(milliseconds: 520);

  Duration get wiggle =>
      isQuiet ? Duration.zero : const Duration(milliseconds: 480);

  Duration get celebrateBurst =>
      isQuiet ? Duration.zero : const Duration(milliseconds: 1850);

  Duration get celebrateBurstBig =>
      isQuiet ? Duration.zero : const Duration(milliseconds: 2400);

  Duration get float =>
      isQuiet ? Duration.zero : const Duration(milliseconds: 2400);

  Duration get twinkle =>
      isQuiet ? Duration.zero : const Duration(milliseconds: 1200);

  Curve get curve => isQuiet ? Curves.linear : Curves.easeOutCubic;

  Curve get popCurve => isQuiet ? Curves.linear : Curves.easeOutBack;
}
