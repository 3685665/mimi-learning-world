import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../../core/accessibility/settings_scope.dart';
import '../../../../core/l10n/learn_copy.dart';
import '../../../../core/theme/app_motion.dart';
import '../../../../domain/models/play_mode.dart';
import '../../../../features/game/match_art_layout.dart';
import '../../../../features/game/play_toys.dart';
import '../../../../features/game/wooden_board.dart';
import '../../../../shared/navigation/play_screen_audio.dart';
import '../../../../shared/services/feedback_service.dart';
import '../../../../shared/widgets/play_stage.dart';
import '../../data/world_catalog.dart';
import '../../domain/game/size_compare_session.dart';
import '../../domain/models/world_game_mode.dart';
import '../../domain/models/world_product.dart';
import '../../domain/world_voice.dart';
import '../widgets/product_art.dart';
import '../widgets/world_play_chrome.dart';

/// Same object at small, medium, and large — match each picture to its shadow.
class SizeCompareScreen extends StatefulWidget {
  const SizeCompareScreen({super.key, required this.categoryId});

  final String categoryId;

  @override
  State<SizeCompareScreen> createState() => _SizeCompareScreenState();
}

class _SizeCompareScreenState extends State<SizeCompareScreen> {
  late SizeCompareSession _session;
  var _burstTick = 0;
  SizeTier? _selectedTier;
  SizeTier? _shakeSlot;
  var _shakeTick = 0;
  var _placeTick = 0;
  SizeTier? _lastPlacedTier;
  var _introSpoken = false;

  @override
  void initState() {
    super.initState();
    _session = SizeCompareSession.newRound(categoryId: widget.categoryId);
    WidgetsBinding.instance.addPostFrameCallback((_) => _speakIntro());
  }

  @override
  void dispose() {
    PlayScreenAudio.stop();
    super.dispose();
  }

  Future<void> _speakIntro() async {
    if (!mounted || _introSpoken || !_session.hasProduct) {
      return;
    }
    _introSpoken = true;
    await WorldVoice.hintSizeCompareRound(context);
  }

  Future<void> _onDrop(SizeTier piece, SizeTier slot) async {
    final feedback = FeedbackService(SettingsScope.of(context).settings);
    if (_session.isComplete || !_session.hasProduct) {
      feedback.tapNow();
      return;
    }
    final outcome = _session.evaluate(piece, slot);
    switch (outcome) {
      case PlacementOutcome.alreadyPlaced:
      case PlacementOutcome.unknownItem:
        feedback.tapNow();
        return;
      case PlacementOutcome.incorrect:
        setState(() {
          _shakeSlot = slot;
          _shakeTick++;
          _selectedTier = null;
        });
        await feedback.gentleMiss();
        if (mounted) {
          setState(() => _shakeSlot = null);
        }
        return;
      case PlacementOutcome.correct:
        feedback.tapNow();
        setState(() {
          _session = _session.placeCorrect(piece);
          _selectedTier = null;
          _lastPlacedTier = piece;
          _placeTick++;
        });
        unawaited(feedback.playSuccessSound());
        unawaited(feedback.success());
        if (_session.isComplete) {
          setState(() => _burstTick++);
          final motion = AppMotion.fromSettings(
            SettingsScope.of(context).settings,
          );
          await WorldPlayChrome.celebrateRoundAndAdvance(
            context,
            motion: motion,
            onAdvance: () {
              if (!mounted) {
                return;
              }
              setState(() {
                _session = _session.nextRound();
                _burstTick = 0;
                _placeTick = 0;
                _lastPlacedTier = null;
              });
            },
          );
        }
    }
  }

  Future<void> _onPieceTap(SizeTier tier) async {
    setState(() => _selectedTier = _selectedTier == tier ? null : tier);
  }

  Future<void> _onSlotTap(SizeTier slot) async {
    if (_selectedTier == null) {
      return;
    }
    await _onDrop(_selectedTier!, slot);
  }

  @override
  Widget build(BuildContext context) {
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    final category = WorldCatalog.categoryById(widget.categoryId);
    final tint = category?.themeColor ?? Theme.of(context).colorScheme.primary;
    final product = _session.product;
    final placed = _session.placedTiers.length;

    return PlayStage(
      pictureOnly: true,
      picturePadding: WorldPlayChrome.picturePadding,
      backdrop: WorldPlayChrome.backdrop(
        context,
        widget.categoryId,
        playMode: PlayMode.match,
        gameMode: WorldGameModeId.sizeCompare,
      ),
      leading: WorldPlayChrome.homeLeading(context),
      overlay: [
        if (_burstTick > 0)
          CelebrationBurst(
            key: ValueKey(_burstTick),
            motion: motion,
            big: true,
          ),
      ],
      footer: [
        Text(
          LearnCopy.of(context, 'silhouetteHint'),
          style: Theme.of(context).textTheme.titleSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        RoundHearts(
          filled: placed,
          total: SizeTier.values.length,
          motion: motion,
        ),
      ],
      child: product == null
          ? const SizedBox.shrink()
          : LayoutBuilder(
              builder: (context, constraints) {
                const count = 3;
                final baseArt = MatchArtLayout.boardArtSize(
                  width: constraints.maxWidth,
                  height: constraints.maxHeight,
                  slotCount: count,
                  pieceCount: count,
                  labelOnPieces: false,
                );
                final gap = MatchArtLayout.gap;
                const rowGap = MatchArtLayout.rowGap;

                final topSlots = Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final tier in _session.slotOrder)
                      _SizeSlot(
                        tier: tier,
                        product: product,
                        tint: tint,
                        baseArt: baseArt,
                        filled: _session.isSlotFilled(tier),
                        highlighted:
                            _selectedTier != null && !_session.isSlotFilled(tier),
                        shakeTick: _shakeSlot == tier ? _shakeTick : 0,
                        placeTick: _lastPlacedTier == tier ? _placeTick : 0,
                        motion: motion,
                        onAccept: _onDrop,
                        onTap: () => _onSlotTap(tier),
                      ),
                  ],
                );

                final bottomPieces = Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final (index, tier)
                        in _session.unplacedTray.indexed) ...[
                      if (index > 0) SizedBox(width: gap),
                      _SizePiece(
                        tier: tier,
                        product: product,
                        tint: tint,
                        baseArt: baseArt,
                        selected: _selectedTier == tier,
                        motion: motion,
                        onTap: () => _onPieceTap(tier),
                      ),
                    ],
                  ],
                );

                return Column(
                  children: [
                    Expanded(
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Padding(
                            padding: EdgeInsets.only(bottom: rowGap / 2),
                            child: topSlots,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Padding(
                            padding: EdgeInsets.only(top: rowGap / 2),
                            child: bottomPieces,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }
}

class _SizeSlot extends StatelessWidget {
  const _SizeSlot({
    required this.tier,
    required this.product,
    required this.tint,
    required this.baseArt,
    required this.filled,
    required this.highlighted,
    required this.shakeTick,
    required this.placeTick,
    required this.motion,
    required this.onAccept,
    required this.onTap,
  });

  final SizeTier tier;
  final WorldProduct product;
  final Color tint;
  final double baseArt;
  final bool filled;
  final bool highlighted;
  final int shakeTick;
  final int placeTick;
  final AppMotion motion;
  final Future<void> Function(SizeTier piece, SizeTier slot) onAccept;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final art = baseArt * tier.scale;
    final cell = MatchArtMetrics.cellExtent(art);

    Widget slot = SizedBox(
      width: cell,
      height: cell,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          if (filled)
            _SizeFloatingArt(
              product: product,
              tint: tint,
              size: art,
            )
          else
            _SizeShadowTarget(
              product: product,
              tint: tint,
              size: art,
              highlight: highlighted,
            ),
        ],
      ),
    );

    if (shakeTick > 0 && !motion.isQuiet) {
      slot = TweenAnimationBuilder<double>(
        key: ValueKey('shake-$shakeTick'),
        tween: Tween(begin: 0, end: 1),
        duration: motion.wiggle,
        builder: (context, t, child) {
          final angle = t >= 1 ? 0.0 : math.sin(t * math.pi * 5) * 0.07 * (1 - t);
          return Transform.rotate(angle: angle, child: child);
        },
        child: slot,
      );
    }

    return Semantics(
      button: true,
      label: tier.name,
      child: DragTarget<SizeTier>(
        onWillAcceptWithDetails: (_) => !filled,
        onAcceptWithDetails: (details) => onAccept(details.data, tier),
        builder: (context, candidate, rejected) {
          final hover = candidate.isNotEmpty || highlighted;
          return GestureDetector(
            onTap: filled ? null : onTap,
            child: AnimatedScale(
              scale: hover ? 1.04 : 1,
              duration: motion.snap,
              child: slot,
            ),
          );
        },
      ),
    );
  }
}

class _SizePiece extends StatelessWidget {
  const _SizePiece({
    required this.tier,
    required this.product,
    required this.tint,
    required this.baseArt,
    required this.selected,
    required this.motion,
    required this.onTap,
  });

  final SizeTier tier;
  final WorldProduct product;
  final Color tint;
  final double baseArt;
  final bool selected;
  final AppMotion motion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final art = baseArt * tier.scale;
    final cell = MatchArtMetrics.cellExtent(art);
    final card = SizedBox(
      width: cell,
      height: cell,
      child: Center(
        child: _SizeFloatingArt(
          product: product,
          tint: tint,
          size: art,
          lifted: selected,
        ),
      ),
    );

    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: Draggable<SizeTier>(
          data: tier,
          rootOverlay: true,
          maxSimultaneousDrags: 1,
          feedback: Transform.scale(
            scale: 1.06,
            child: Material(
              color: Colors.transparent,
              child: _SizeFloatingArt(
                product: product,
                tint: tint,
                size: art,
                lifted: true,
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

class _SizeFloatingArt extends StatelessWidget {
  const _SizeFloatingArt({
    required this.product,
    required this.tint,
    required this.size,
    this.lifted = false,
  });

  final WorldProduct product;
  final Color tint;
  final double size;
  final bool lifted;

  @override
  Widget build(BuildContext context) {
    final blur = lifted ? 10.0 : 6.0;
    final dropY = lifted ? 7.0 : 4.0;
    final shadowAlpha = lifted ? 0.42 : 0.34;

    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        Transform.translate(
          offset: Offset(0, dropY),
          child: ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                WoodenColors.grooveDeep.withValues(alpha: shadowAlpha),
                BlendMode.srcIn,
              ),
              child: ProductArt(product: product, tint: tint, size: size),
            ),
          ),
        ),
        ProductArt(product: product, tint: tint, size: size),
      ],
    );
  }
}

class _SizeShadowTarget extends StatelessWidget {
  const _SizeShadowTarget({
    required this.product,
    required this.tint,
    required this.size,
    required this.highlight,
  });

  final WorldProduct product;
  final Color tint;
  final double size;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final art = size * 0.96;
    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        Transform.translate(
          offset: const Offset(0, 2),
          child: ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                Colors.black.withValues(alpha: 0.28),
                BlendMode.srcIn,
              ),
              child: ProductArt(product: product, tint: tint, size: art),
            ),
          ),
        ),
        ColorFiltered(
          colorFilter: ColorFilter.mode(
            WoodenColors.slotSilhouette.withValues(alpha: 0.88),
            BlendMode.modulate,
          ),
          child: ProductArt(product: product, tint: tint, size: art),
        ),
        if (highlight)
          IgnorePointer(
            child: ProductArt(
              product: product,
              tint: tint,
              size: art * 1.02,
            ),
          ),
      ],
    );
  }
}
