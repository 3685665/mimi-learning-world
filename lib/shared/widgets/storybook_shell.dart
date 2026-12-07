import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/play_typography.dart';

/// Nearly invisible frame — the picture is the button.
class GlassTile extends StatelessWidget {
  const GlassTile({
    super.key,
    required this.child,
    this.tint,
    this.selected = false,
    this.radius = 24,
    this.padding,
  });

  final Widget child;
  final Color? tint;
  final bool selected;
  final double radius;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final accent = tint ?? AppColors.blush;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: accent.withValues(alpha: selected ? 0.22 : 0.11),
        border: Border.all(
          color: selected
              ? accent.withValues(alpha: 0.72)
              : Colors.white.withValues(alpha: 0.42),
          width: selected ? 2.5 : 1.5,
        ),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: accent.withValues(alpha: 0.35),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(8),
        child: child,
      ),
    );
  }
}

/// Optional whisper of a plate — mostly sky shows through.
class StorybookPlate extends StatelessWidget {
  const StorybookPlate({
    super.key,
    required this.child,
    this.tint,
    this.padding = const EdgeInsets.all(12),
    this.transparent = false,
  });

  final Widget child;
  final Color? tint;
  final EdgeInsets padding;
  final bool transparent;

  @override
  Widget build(BuildContext context) {
    if (transparent) {
      return Padding(padding: padding, child: child);
    }
    final accent = tint ?? AppColors.blush;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        color: accent.withValues(alpha: 0.1),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.38),
          width: 1.5,
        ),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

/// Glow behind an illustration; the circle itself stays airy.
class IllustrationSpotlight extends StatelessWidget {
  const IllustrationSpotlight({
    super.key,
    required this.color,
    required this.size,
    required this.child,
  });

  final Color color;
  final double size;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  color.withValues(alpha: 0.42),
                  color.withValues(alpha: 0.12),
                  Colors.transparent,
                ],
                stops: const [0.32, 0.68, 1],
              ),
            ),
            child: const SizedBox.expand(),
          ),
          child,
        ],
      ),
    );
  }
}

/// Soft label — readable but not a solid block.
class StoryPill extends StatelessWidget {
  const StoryPill({
    super.key,
    required this.label,
    required this.color,
    this.compact = false,
  });

  final String label;
  final Color color;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.28),
        borderRadius: BorderRadius.circular(compact ? 14 : 18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.55), width: 1.5),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 10 : 14,
          vertical: compact ? 4 : 6,
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: compact
              ? context.playType.navTabCompact
              : context.playType.navTab,
        ),
      ),
    );
  }
}

/// Side-by-side row of tappable picture cards with gentle drift.
class PictureStrip extends StatelessWidget {
  const PictureStrip({
    super.key,
    required this.height,
    required this.itemWidth,
    required this.items,
    this.spacing = 12,
  });

  final double height;
  final double itemWidth;
  final List<Widget> items;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        itemCount: items.length,
        separatorBuilder: (_, _) => SizedBox(width: spacing),
        itemBuilder: (context, index) {
          return SizedBox(
            width: itemWidth,
            child: items[index],
          );
        },
      ),
    );
  }
}
