import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/l10n/l10n_lookup.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_surfaces.dart';
import '../../core/theme/play_typography.dart';
import '../../domain/models/game_item.dart';
import '../../shared/widgets/item_illustration.dart';
import 'wooden_board.dart';

export '../../shared/widgets/celebration_screen_fx.dart' show CelebrationBurst;

class RoundHearts extends StatelessWidget {
  const RoundHearts({
    super.key,
    required this.filled,
    required this.total,
    this.motion,
  });

  final int filled;
  final int total;
  final AppMotion? motion;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < total; i++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: _HeartDot(
              filled: i < filled,
              popOnFill: i == filled - 1 ? filled : 0,
              motion: motion,
            ),
          ),
      ],
    );
  }
}

class _HeartDot extends StatelessWidget {
  const _HeartDot({
    required this.filled,
    required this.popOnFill,
    this.motion,
  });

  final bool filled;
  final int popOnFill;
  final AppMotion? motion;

  @override
  Widget build(BuildContext context) {
    final heart = CustomPaint(
      size: const Size(18, 16),
      painter: _HeartFillPainter(filled: filled),
    );
    final m = motion;
    if (m == null || m.isQuiet || popOnFill <= 0 || !filled) {
      return heart;
    }
    return TweenAnimationBuilder<double>(
      key: ValueKey(popOnFill),
      tween: Tween(begin: 1, end: 1.34),
      duration: m.snap,
      curve: m.popCurve,
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: heart,
    );
  }
}

class _HeartFillPainter extends CustomPainter {
  const _HeartFillPainter({required this.filled});

  final bool filled;

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final s = size.shortestSide * 0.46;
    final path = Path()
      ..moveTo(c.dx, c.dy + s * 0.42)
      ..cubicTo(
        c.dx + s * 1.1,
        c.dy - s * 0.12,
        c.dx + s * 0.52,
        c.dy - s * 1.0,
        c.dx,
        c.dy - s * 0.22,
      )
      ..cubicTo(
        c.dx - s * 0.52,
        c.dy - s * 1.0,
        c.dx - s * 1.1,
        c.dy - s * 0.12,
        c.dx,
        c.dy + s * 0.42,
      );
    canvas.drawPath(
      path,
      Paint()
        ..color = filled ? const Color(0xFFF0A8C4) : const Color(0xFFE9D3DC),
    );
    if (filled) {
      canvas.drawPath(
        path,
        Paint()
          ..color = const Color(0xFFFFF8F2).withValues(alpha: 0.45)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.1,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _HeartFillPainter oldDelegate) =>
      oldDelegate.filled != filled;
}

class CandyActionButton extends StatelessWidget {
  const CandyActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.filled = true,
    this.accent,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool filled;

  /// When set, tints the candy gradient (defaults to blush).
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    final tone = accent ?? AppColors.blush;
    return Opacity(
      opacity: enabled ? 1 : 0.42,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: onPressed,
          child: Ink(
            decoration: AppSurfaces.candyButton(accent: tone, filled: filled),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 15),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: context.playType.chip.copyWith(
                  color: filled ? AppColors.ink : AppColors.ink.withValues(alpha: 0.88),
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A tight burst centred in a small box — puzzle snaps, crayon dabs.
class MiniPointBurst extends StatefulWidget {
  const MiniPointBurst({
    super.key,
    required this.motion,
    this.tint,
    this.intensity = 1,
  });

  final AppMotion motion;
  final Color? tint;
  final double intensity;

  @override
  State<MiniPointBurst> createState() => _MiniPointBurstState();
}

class _MiniPointBurstState extends State<MiniPointBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.motion.isQuiet
          ? Duration.zero
          : widget.motion.land + widget.motion.snap,
    );
    if (!widget.motion.isQuiet) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.motion.isQuiet) {
      return const SizedBox.shrink();
    }
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: _MiniBurstPainter(
            t: _controller.value,
            tint: widget.tint,
            strength: widget.motion.particleStrength * widget.intensity,
            count: (widget.motion.burstCount(big: false) * 0.55).round().clamp(6, 14),
          ),
        );
      },
    );
  }
}

class _MiniBurstPainter extends CustomPainter {
  const _MiniBurstPainter({
    required this.t,
    required this.strength,
    required this.count,
    this.tint,
  });

  final double t;
  final double strength;
  final int count;
  final Color? tint;

  static const _colors = [
    Color(0xFFF0A8C4),
    Color(0xFFE6C25A),
    Color(0xFFB7E3D0),
    Color(0xFFD9C7F0),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final origin = Offset(size.width / 2, size.height / 2);
    final fade = (1 - t).clamp(0.0, 1.0);
    final ringT = (t / 0.35).clamp(0.0, 1.0);
    if (ringT > 0 && ringT < 1) {
      canvas.drawCircle(
        origin,
        size.shortestSide * 0.12 * Curves.easeOut.transform(ringT) * strength,
        Paint()
          ..color = (tint ?? WoodenColors.highlight)
              .withValues(alpha: 0.5 * (1 - ringT))
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.4,
      );
    }
    for (var i = 0; i < count; i++) {
      final angle = (i / count) * math.pi * 2 + t * 1.1;
      final dist = size.shortestSide * 0.08 * Curves.easeOut.transform(t) * strength;
      final p = origin + Offset(math.cos(angle) * dist, math.sin(angle) * dist);
      final c = tint ?? _colors[i % _colors.length];
      canvas.drawCircle(
        p,
        (3.2 * fade + 1) * strength.clamp(0.7, 1.3),
        Paint()..color = c.withValues(alpha: 0.85 * fade),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _MiniBurstPainter oldDelegate) =>
      oldDelegate.t != t || oldDelegate.tint != tint;
}

class DropSlot extends StatelessWidget {
  const DropSlot({
    super.key,
    required this.item,
    required this.filled,
    required this.hinted,
    required this.glowing,
    required this.scale,
    required this.motion,
    required this.onAccept,
    required this.onTap,
    this.showLabel = true,
    this.silhouette = false,
    this.artSize,
    this.shakeTick = 0,
    this.placeTick = 0,
  });

  final GameItem item;
  final bool filled;
  final bool hinted;
  final bool glowing;
  final double scale;
  final AppMotion motion;
  final Future<void> Function(GameItem item, String targetId) onAccept;
  final VoidCallback onTap;
  final bool showLabel;
  final bool silhouette;
  final double? artSize;
  final int shakeTick;

  /// Non-zero when this slot just accepted a correct piece (drives snap FX).
  final int placeTick;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final size = artSize ?? responsiveArtSize(context, scale: scale);
    final label = localizeItem(l10n, item.id);

    return Semantics(
      label: label,
      button: true,
      child: DragTarget<GameItem>(
        onWillAcceptWithDetails: (_) => !filled,
        onAcceptWithDetails: (details) =>
            onAccept(details.data, item.id),
        builder: (context, candidate, rejected) {
          final hovering = candidate.isNotEmpty;
          final highlight = hovering || glowing || hinted;
          final cell = MatchArtMetrics.cellExtent(size);
          final rejectedPulse = rejected.isNotEmpty && !motion.isQuiet;

          Widget slot = SizedBox(
            width: cell,
            height: cell,
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                if (filled)
                  _MatchPlacedSnap(
                    key: ValueKey('placed-${item.id}-$placeTick'),
                    motion: motion,
                    placeTick: placeTick,
                    child: MatchFloatingArt(itemId: item.id, size: size),
                  )
                else
                  AnimatedScale(
                    scale: rejectedPulse ? 0.94 : 1,
                    duration: motion.snap,
                    curve: motion.popCurve,
                    child: MatchSlotTarget(
                      itemId: item.id,
                      size: size,
                      highlight: highlight,
                      silhouette: silhouette,
                    ),
                  ),
                if (placeTick > 0 && !motion.isQuiet)
                  IgnorePointer(
                    child: _MatchSlotRingFlash(
                      key: ValueKey('ring-${item.id}-$placeTick'),
                      motion: motion,
                      cell: cell,
                    ),
                  ),
                if (placeTick > 0 && motion.showParticles)
                  IgnorePointer(
                    child: MiniPointBurst(
                      key: ValueKey('spark-${item.id}-$placeTick'),
                      motion: motion,
                      intensity: 0.9,
                    ),
                  ),
              ],
            ),
          );

          if (shakeTick > 0) {
            slot = _MatchMissWiggle(
              key: ValueKey('shake-$shakeTick'),
              motion: motion,
              child: slot,
            );
          }

          return GestureDetector(
            onTap: filled ? null : onTap,
            child: slot,
          );
        },
      ),
    );
  }
}

class _MatchPlacedSnap extends StatelessWidget {
  const _MatchPlacedSnap({
    super.key,
    required this.motion,
    required this.placeTick,
    required this.child,
  });

  final AppMotion motion;
  final int placeTick;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (motion.isQuiet || placeTick <= 0) {
      return child;
    }
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: motion.land,
      curve: Curves.easeOutBack,
      builder: (context, t, child) {
        final eased = Curves.easeOutBack.transform(t.clamp(0.0, 1.0));
        final pop = 0.76 + eased * 0.24;
        final squash = math.sin(t * math.pi) * 0.08 * (1 - t);
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.diagonal3Values(
            pop * (1 + squash * 0.3),
            pop * (1 - squash * 0.22),
            1,
          ),
          child: child,
        );
      },
      child: child,
    );
  }
}

class _MatchSlotRingFlash extends StatelessWidget {
  const _MatchSlotRingFlash({
    super.key,
    required this.motion,
    required this.cell,
  });

  final AppMotion motion;
  final double cell;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: motion.land,
      curve: Curves.easeOutCubic,
      builder: (context, t, _) {
        if (t <= 0 || t >= 1) {
          return const SizedBox.shrink();
        }
        return CustomPaint(
          size: Size.square(cell),
          painter: _SlotRingPainter(t: t),
        );
      },
    );
  }
}

class _MatchMissWiggle extends StatelessWidget {
  const _MatchMissWiggle({
    super.key,
    required this.motion,
    required this.child,
  });

  final AppMotion motion;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (motion.isQuiet) {
      return child;
    }
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: motion.wiggle,
      builder: (context, t, child) {
        final angle = t >= 1
            ? 0.0
            : math.sin(t * math.pi * 5) * 0.07 * (1 - t);
        return Transform.rotate(angle: angle, child: child);
      },
      child: child,
    );
  }
}

/// Shakes its child when [tick] increments — wrong answers, misses.
class WiggleOnTick extends StatefulWidget {
  const WiggleOnTick({
    super.key,
    required this.tick,
    required this.motion,
    required this.child,
  });

  final int tick;
  final AppMotion motion;
  final Widget child;

  @override
  State<WiggleOnTick> createState() => _WiggleOnTickState();
}

class _WiggleOnTickState extends State<WiggleOnTick>
    with SingleTickerProviderStateMixin {
  AnimationController? _shake;
  var _lastTick = 0;

  @override
  void initState() {
    super.initState();
    _lastTick = widget.tick;
  }

  @override
  void didUpdateWidget(WiggleOnTick oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.tick != _lastTick && widget.tick > 0) {
      _lastTick = widget.tick;
      if (!widget.motion.isQuiet) {
        _shake?.dispose();
        _shake = AnimationController(
          vsync: this,
          duration: widget.motion.wiggle,
        )..forward();
      }
    }
  }

  @override
  void dispose() {
    _shake?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_shake == null) {
      return widget.child;
    }
    return AnimatedBuilder(
      animation: _shake!,
      builder: (context, child) {
        final t = _shake!.value;
        final angle =
            t >= 1 ? 0.0 : math.sin(t * math.pi * 5) * 0.08 * (1 - t);
        return Transform.rotate(angle: angle, child: child);
      },
      child: widget.child,
    );
  }
}

class _SlotRingPainter extends CustomPainter {
  const _SlotRingPainter({required this.t});

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final r = size.shortestSide * (0.32 + Curves.easeOut.transform(t) * 0.38);
    canvas.drawCircle(
      center,
      r,
      Paint()
        ..color = WoodenColors.highlight.withValues(alpha: 0.55 * (1 - t))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.2 * (1 - t * 0.4),
    );
  }

  @override
  bool shouldRepaint(covariant _SlotRingPainter oldDelegate) =>
      oldDelegate.t != t;
}

class DraggablePiece extends StatelessWidget {
  const DraggablePiece({
    super.key,
    required this.item,
    required this.label,
    required this.selected,
    required this.motion,
    required this.onTap,
    this.showLabel = true,
    this.artSize,
  });

  final GameItem item;
  final String label;
  final bool selected;
  final AppMotion motion;
  final VoidCallback onTap;
  final bool showLabel;
  final double? artSize;

  @override
  Widget build(BuildContext context) {
    final card = PieceCard(
      item: item,
      label: label,
      selected: selected,
      showLabel: showLabel,
      artSize: artSize,
    );

    return Semantics(
      button: true,
      label: label,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: Draggable<GameItem>(
          data: item,
          rootOverlay: true,
          dragAnchorStrategy: childDragAnchorStrategy,
          maxSimultaneousDrags: 1,
          feedback: Transform.scale(
            scale: 1.06,
            filterQuality: FilterQuality.high,
            child: Material(
              color: Colors.transparent,
              child: PieceCard(
                item: item,
                label: label,
                selected: true,
                lifted: true,
                showLabel: showLabel,
                artSize: artSize,
              ),
            ),
          ),
          childWhenDragging: Opacity(opacity: 0.14, child: card),
          child: AnimatedScale(
            scale: selected ? 1.05 : 1,
            duration: motion.snap,
            curve: motion.popCurve,
            child: card,
          ),
        ),
      ),
    );
  }
}

class PieceCard extends StatelessWidget {
  const PieceCard({
    super.key,
    required this.item,
    required this.label,
    required this.selected,
    this.lifted = false,
    this.showLabel = true,
    this.artSize,
  });

  final GameItem item;
  final String label;
  final bool selected;
  final bool lifted;
  final bool showLabel;
  final double? artSize;

  @override
  Widget build(BuildContext context) {
    final art =
        artSize ?? responsiveArtSize(context, scale: 1, min: 72, max: 280);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MatchFloatingArt(
          itemId: item.id,
          size: art,
          lifted: lifted,
          selected: selected,
        ),
        if (showLabel) ...[
          const SizedBox(height: 6),
          SizedBox(
            width: MatchArtMetrics.cellExtent(art),
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: context.playType.itemLabel.copyWith(
                color: WoodenColors.grooveDeep.withValues(alpha: 0.9),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class PlayTray extends StatelessWidget {
  const PlayTray({super.key, required this.child, this.tint = AppColors.blush});

  final Widget child;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return KeyedSubtree(key: ValueKey(tint.toARGB32()), child: child);
  }
}
