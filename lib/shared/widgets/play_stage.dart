import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/l10n/learn_copy.dart';
import '../../core/theme/app_surfaces.dart';
import '../navigation/play_screen_audio.dart';
import 'home_atmosphere.dart';
import 'soft_circle_button.dart';

/// Measurements the landscape stage hands to whoever stands on it.
///
/// Everything is derived from the safe-area size, so a phone held sideways
/// (roughly 780 by 360) and a tablet (1180 by 820) get the same composition
/// at different scales rather than two separate layouts.
@immutable
class StageMetrics {
  const StageMetrics({
    required this.size,
    required this.railWidth,
    required this.buddySize,
    required this.compact,
  });

  factory StageMetrics.fromSize(Size size) {
    final compact = size.height < 440;
    final rail = (size.width * 0.29).clamp(196.0, 330.0);
    final buddy = math.min(rail * 0.52, size.height * 0.36).clamp(64.0, 168.0);
    return StageMetrics(
      size: size,
      railWidth: rail,
      buddySize: buddy,
      compact: compact,
    );
  }

  /// The whole safe area.
  final Size size;

  /// Width of the friend's rail on the leading side.
  final double railWidth;

  /// Diameter to draw the host friend at.
  final double buddySize;

  /// True on phones, where every vertical pixel matters.
  final bool compact;

  /// Width left for the play area once the rail has its share.
  double get stageWidth => size.width - railWidth;

  /// How wide the speech cloud may grow inside the rail.
  double get cloudWidth => railWidth - 48;

  /// Diameter for the small round buttons in the stage header.
  double get buttonSize => compact ? 46 : 54;

  /// The metrics of the nearest enclosing [PlayStage].
  static StageMetrics of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<_StageScope>();
    assert(scope != null, 'StageMetrics.of used outside a PlayStage');
    return scope!.metrics;
  }

  /// Like [of], but usable where no stage may be present.
  static StageMetrics? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_StageScope>()?.metrics;
  }
}

class _StageScope extends InheritedWidget {
  const _StageScope({required this.metrics, required super.child});

  final StageMetrics metrics;

  @override
  bool updateShouldNotify(_StageScope oldWidget) =>
      oldWidget.metrics.size != metrics.size;
}

/// The one landscape composition every screen shares.
///
/// The host friend stands on a rail down the leading edge and talks from a
/// cloud beneath their feet; the game fills the rest. Keeping the friend in
/// the same place on every screen is what lets a child who cannot read yet
/// know where to look for help.
class PlayStage extends StatelessWidget {
  const PlayStage({
    super.key,
    this.leading,
    this.title,
    this.buddy = _emptyBuddy,
    this.speech = '',
    this.speechMaxLines = 4,
    this.onBuddyTap,
    this.footer = const [],
    this.actions = const [],
    this.backdrop = const [],
    this.overlay = const [],
    this.framed = false,
    this.frameTint,
    this.pictureOnly = false,
    this.promoCapture = false,
    this.picturePadding,
    required this.child,
  });

  static Widget _emptyBuddy(BuildContext context, StageMetrics metrics) =>
      const SizedBox.shrink();

  /// Back or home button, top of the rail.
  final Widget? leading;

  /// Ribbon centred over the stage.
  final Widget? title;

  /// Draws the host at the size the stage decides on.
  final Widget Function(BuildContext context, StageMetrics metrics) buddy;

  /// What the host is saying right now.
  final String speech;
  final int speechMaxLines;
  final VoidCallback? onBuddyTap;

  /// Progress, prompts and buttons stacked under the speech cloud.
  final List<Widget> footer;

  /// Small round buttons in the top trailing corner of the stage.
  final List<Widget> actions;

  /// Full-bleed layers painted behind everything, e.g. [WorldBackdrop].
  final List<Widget> backdrop;

  /// Full-bleed layers painted over everything, e.g. a celebration burst.
  final List<Widget> overlay;

  /// Wraps the play area in a soft translucent plate so it reads as a board.
  final bool framed;
  final Color? frameTint;

  /// Full-bleed play: no side rail, title, or speech — pictures use the screen.
  final bool pictureOnly;

  /// Store screenshots: hide chrome and tighten padding so art fills the frame.
  final bool promoCapture;

  /// Overrides [_PictureBoard] inset; use for modes that need every pixel (e.g. colour).
  final EdgeInsets? picturePadding;

  /// The play area itself.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        fit: StackFit.expand,
        children: [
          ...backdrop,
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final metrics = StageMetrics.fromSize(constraints.biggest);
                return _StageScope(
                  metrics: metrics,
                  child: pictureOnly
                      ? _PictureBoard(stage: this, metrics: metrics)
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SizedBox(
                              width: metrics.railWidth,
                              child: _Rail(stage: this, metrics: metrics),
                            ),
                            Expanded(
                              child: _Board(stage: this, metrics: metrics),
                            ),
                          ],
                        ),
                );
              },
            ),
          ),
          ...overlay,
        ],
      ),
    );
  }
}

class _PictureBoard extends StatelessWidget {
  const _PictureBoard({required this.stage, required this.metrics});

  final PlayStage stage;
  final StageMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final leading = stage.leading;
    final actions = stage.actions;
    final footer = stage.footer;

    Widget body = stage.child;
    if (stage.framed) {
      final tint = stage.frameTint ?? const Color(0xFFFFFCF8);
      body = DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFFFFFCF8).withValues(alpha: 0.34),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: Color.lerp(tint, Colors.white, 0.55)!.withValues(alpha: 0.9),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: tint.withValues(alpha: 0.25),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Padding(padding: const EdgeInsets.all(8), child: body),
        ),
      );
    }

    final hideChrome = stage.promoCapture;
    final hasHeader =
        !hideChrome && (leading != null || actions.isNotEmpty);

    final inset = hideChrome
        ? EdgeInsets.zero
        : (stage.picturePadding ??
              EdgeInsets.fromLTRB(6, metrics.compact ? 4 : 8, 12, 10));

    return Padding(
      padding: inset,
      child: Column(
        children: [
          if (hasHeader)
            SizedBox(
              height: metrics.buttonSize,
              child: Row(
                children: [
                  ?leading,
                  const Spacer(),
                  for (final (index, action) in actions.indexed) ...[
                    if (index > 0) const SizedBox(width: 6),
                    action,
                  ],
                ],
              ),
            ),
          if (hasHeader) SizedBox(height: metrics.compact ? 4 : 8),
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                body,
                if (!hideChrome && footer.isNotEmpty)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: metrics.compact ? 4 : 8,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (final (index, item) in footer.indexed) ...[
                          if (index > 0) const SizedBox(height: 6),
                          item,
                        ],
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Rail extends StatelessWidget {
  const _Rail({required this.stage, required this.metrics});

  final PlayStage stage;
  final StageMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final leading = stage.leading;
    final maxLines = metrics.compact
        ? math.min(stage.speechMaxLines, 3)
        : stage.speechMaxLines;

    final host = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        stage.buddy(context, metrics),
        SpeechCloud(
          text: stage.speech,
          maxLines: maxLines,
          maxWidth: metrics.cloudWidth,
          tail: CloudTail.up,
          textAlign: TextAlign.center,
        ),
      ],
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(10, metrics.compact ? 4 : 8, 4, 8),
      child: Column(
        children: [
          if (leading != null)
            Align(alignment: AlignmentDirectional.centerStart, child: leading),
          Expanded(
            child: Center(
              // On the shortest phones the friend and a long line will not
              // both fit; shrinking the pair a little beats clipping either.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: stage.onBuddyTap == null
                    ? host
                    : GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: stage.onBuddyTap,
                        child: host,
                      ),
              ),
            ),
          ),
          for (final (index, item) in stage.footer.indexed) ...[
            if (index > 0) const SizedBox(height: 6),
            item,
          ],
        ],
      ),
    );
  }
}

class _Board extends StatelessWidget {
  const _Board({required this.stage, required this.metrics});

  final PlayStage stage;
  final StageMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final title = stage.title;
    final actions = stage.actions;
    final hasHeader = title != null || actions.isNotEmpty;

    Widget body = stage.child;
    if (stage.framed) {
      final tint = stage.frameTint ?? const Color(0xFFFFFCF8);
      body = DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFFFFFCF8).withValues(alpha: 0.34),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: Color.lerp(tint, Colors.white, 0.55)!.withValues(alpha: 0.9),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: tint.withValues(alpha: 0.25),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Padding(padding: const EdgeInsets.all(8), child: body),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(6, metrics.compact ? 4 : 8, 12, 10),
      child: Column(
        children: [
          if (hasHeader)
            SizedBox(
              height: metrics.buttonSize,
              child: Row(
                children: [
                  // Mirror the action buttons so the title sits truly centred.
                  SizedBox(width: actions.length * (metrics.buttonSize + 6)),
                  Expanded(
                    child: Center(child: title ?? const SizedBox.shrink()),
                  ),
                  for (final (index, action) in actions.indexed) ...[
                    if (index > 0) const SizedBox(width: 6),
                    action,
                  ],
                ],
              ),
            ),
          if (hasHeader) SizedBox(height: metrics.compact ? 4 : 8),
          Expanded(child: body),
        ],
      ),
    );
  }
}

/// The soft round button used in a stage header or rail, sized by the stage.
class StageButton extends StatelessWidget {
  const StageButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.background = AppSurfaces.frostedBlush,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final Color background;

  @override
  Widget build(BuildContext context) {
    final size = StageMetrics.maybeOf(context)?.buttonSize ?? 54;
    return SoftCircleButton(
      tooltip: tooltip,
      icon: icon,
      background: background,
      size: size,
      onPressed: onPressed,
    );
  }
}

/// The one way out of every game: an arrow back to the aisle's shelves.
///
/// Always in the top-start corner, always the same glyph, so a child learns
/// it once. Stops speech and sounds as it leaves.
class StageBackButton extends StatelessWidget {
  const StageBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return StageButton(
      key: const Key('stage-back'),
      tooltip: LearnCopy.of(context, 'back'),
      icon: Icons.arrow_back_rounded,
      onPressed: () => PlayScreenAudio.popHome(context),
    );
  }
}
