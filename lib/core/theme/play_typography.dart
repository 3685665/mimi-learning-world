import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Playful, high-contrast styles for labels and prompts in game screens.
@immutable
class PlayTypography extends ThemeExtension<PlayTypography> {
  const PlayTypography({
    required this.itemLabel,
    required this.prompt,
    required this.sectionTitle,
    required this.chip,
    required this.navTab,
    required this.navTabCompact,
  });

  final TextStyle itemLabel;
  final TextStyle prompt;
  final TextStyle sectionTitle;
  final TextStyle chip;
  final TextStyle navTab;
  final TextStyle navTabCompact;

  static const _labelHalo = <Shadow>[
    Shadow(
      color: Color(0xE6FFFCF8),
      blurRadius: 10,
      offset: Offset(0, 1),
    ),
  ];

  static PlayTypography fromTheme(TextTheme textTheme, String fontFamily) {
    TextStyle styled(
      TextStyle? seed, {
      required double fontSize,
      FontWeight fontWeight = FontWeight.w700,
      double height = 1.15,
      double letterSpacing = 0.15,
      List<Shadow>? shadows,
    }) {
      return (seed ?? const TextStyle()).copyWith(
        fontFamily: fontFamily,
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height,
        letterSpacing: letterSpacing,
        color: AppColors.ink,
        shadows: shadows,
      );
    }

    // Sizes are chosen for a child who is only beginning to recognise words:
    // labels under pictures stay short and large, prompts read like a sign.
    return PlayTypography(
      itemLabel: styled(
        textTheme.labelLarge,
        fontSize: 18,
        fontWeight: FontWeight.w700,
        height: 1.1,
        letterSpacing: 0.2,
        shadows: _labelHalo,
      ),
      prompt: styled(
        textTheme.titleMedium,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: 0.12,
        shadows: _labelHalo,
      ),
      sectionTitle: styled(
        textTheme.titleLarge,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 1.18,
        letterSpacing: 0.08,
        shadows: _labelHalo,
      ),
      chip: styled(
        textTheme.titleSmall,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.12,
        letterSpacing: 0.1,
      ),
      navTab: styled(
        textTheme.titleSmall,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.08,
        letterSpacing: 0.12,
        shadows: _labelHalo,
      ),
      navTabCompact: styled(
        textTheme.titleSmall,
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.05,
        letterSpacing: 0.1,
        shadows: _labelHalo,
      ),
    );
  }

  @override
  PlayTypography copyWith({
    TextStyle? itemLabel,
    TextStyle? prompt,
    TextStyle? sectionTitle,
    TextStyle? chip,
    TextStyle? navTab,
    TextStyle? navTabCompact,
  }) {
    return PlayTypography(
      itemLabel: itemLabel ?? this.itemLabel,
      prompt: prompt ?? this.prompt,
      sectionTitle: sectionTitle ?? this.sectionTitle,
      chip: chip ?? this.chip,
      navTab: navTab ?? this.navTab,
      navTabCompact: navTabCompact ?? this.navTabCompact,
    );
  }

  @override
  PlayTypography lerp(ThemeExtension<PlayTypography>? other, double t) {
    if (other is! PlayTypography) {
      return this;
    }
    return PlayTypography(
      itemLabel: TextStyle.lerp(itemLabel, other.itemLabel, t)!,
      prompt: TextStyle.lerp(prompt, other.prompt, t)!,
      sectionTitle: TextStyle.lerp(sectionTitle, other.sectionTitle, t)!,
      chip: TextStyle.lerp(chip, other.chip, t)!,
      navTab: TextStyle.lerp(navTab, other.navTab, t)!,
      navTabCompact: TextStyle.lerp(navTabCompact, other.navTabCompact, t)!,
    );
  }
}

extension PlayTypographyContext on BuildContext {
  PlayTypography get playType =>
      Theme.of(this).extension<PlayTypography>() ??
      PlayTypography.fromTheme(Theme.of(this).textTheme, 'Fredoka');
}
