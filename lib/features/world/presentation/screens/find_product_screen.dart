import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/accessibility/settings_scope.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_motion.dart';
import '../../../../domain/models/play_mode.dart';
import '../../../../features/game/play_toys.dart';
import '../../../../shared/navigation/play_screen_audio.dart';
import '../../../../shared/services/feedback_service.dart';
import '../../../../shared/widgets/play_stage.dart';
import '../../data/world_catalog.dart';
import '../../domain/game/find_product_session.dart';
import '../../domain/models/world_game_mode.dart';
import '../../domain/models/world_product.dart';
import '../../domain/world_voice.dart';
import '../../l10n/world_copy.dart';
import '../widgets/market_panel_chrome.dart';
import '../widgets/product_art.dart';
import '../widgets/product_shelf_tile.dart';
import '../widgets/world_play_chrome.dart';
import '../widgets/world_shelf_grid.dart';

/// "Find this one": the wanted product on a card, the shelf beside it.
///
/// The card and the shelf never overlap; the card speaks the name when it
/// changes and again when tapped, so a child who cannot read can still play
/// by ear.
class FindProductScreen extends StatefulWidget {
  const FindProductScreen({super.key, required this.categoryId});

  final String categoryId;

  @override
  State<FindProductScreen> createState() => _FindProductScreenState();
}

class _FindProductScreenState extends State<FindProductScreen>
    with TickerProviderStateMixin {
  late FindProductSession _session;
  var _burstTick = 0;
  String? _shakeId;
  String? _hintTargetId;
  String? _announcedTargetId;
  late AnimationController _shake;
  late AnimationController _hintPulse;

  @override
  void initState() {
    super.initState();
    _session = FindProductSession.newRound(categoryId: widget.categoryId);
    _shake = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _hintPulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _announceTarget());
  }

  @override
  void dispose() {
    PlayScreenAudio.stop();
    _shake.dispose();
    _hintPulse.dispose();
    super.dispose();
  }

  /// Says the wanted product's name once per target.
  void _announceTarget({bool force = false}) {
    if (!mounted) {
      return;
    }
    final targetId = _session.currentTargetId;
    if (targetId == null || (!force && targetId == _announcedTargetId)) {
      return;
    }
    _announcedTargetId = targetId;
    unawaited(WorldVoice.sayProductName(context, targetId));
  }

  Future<void> _onTap(String id) async {
    final feedback = FeedbackService(SettingsScope.of(context).settings);
    if (_session.isComplete) {
      return;
    }
    if (_session.tapCorrect(id)) {
      feedback.tapNow();
      unawaited(feedback.playSuccessSound());
      unawaited(feedback.success());
      setState(() => _burstTick++);
      if (_session.isComplete) {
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
            });
            WidgetsBinding.instance.addPostFrameCallback(
              (_) => _announceTarget(),
            );
          },
        );
      } else {
        // Give the cheer a beat before the next name.
        await Future<void>.delayed(const Duration(milliseconds: 700));
        _announceTarget();
      }
      return;
    }
    await feedback.gentleMiss();
    if (!mounted) {
      return;
    }
    unawaited(
      WorldVoice.hintFindTarget(context, _session.currentTargetId),
    );
    setState(() {
      _shakeId = id;
      _hintTargetId = _session.currentTargetId;
    });
    await _shake.forward(from: 0);
    await _hintPulse.forward(from: 0);
    if (mounted) {
      setState(() {
        _shakeId = null;
        _hintTargetId = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    final category = WorldCatalog.categoryById(widget.categoryId);
    final tint = category?.themeColor ?? Theme.of(context).colorScheme.primary;
    final targetId = _session.currentTargetId;
    final target = targetId == null ? null : _session.product(targetId);

    return PlayStage(
      pictureOnly: true,
      picturePadding: const EdgeInsets.fromLTRB(10, 2, 10, 8),
      backdrop: WorldPlayChrome.backdrop(
        context,
        widget.categoryId,
        playMode: PlayMode.listen,
        gameMode: WorldGameModeId.findTheProduct,
      ),
      leading: WorldPlayChrome.homeLeading(context),
      overlay: [
        if (_burstTick > 0)
          CelebrationBurst(
            key: ValueKey(_burstTick),
            motion: motion,
            big: _session.isComplete,
          ),
      ],
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stageW = constraints.maxWidth;
          final stageH = constraints.maxHeight;
          final compact =
              StageMetrics.maybeOf(context)?.compact ?? stageH < 320;
          const gap = 12.0;
          final cardWidth = (stageW * 0.3).clamp(200.0, 300.0);
          final shelfW = stageW - cardWidth - gap;
          final layout = WorldPlayChrome.findProductShelfLayout(
            width: shelfW,
            height: stageH,
            itemCount: _session.shelfProductIds.length,
            footerReserve: 0,
          );

          return Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: cardWidth,
                child: Center(
                  child: SizedBox(
                    // On tall screens the card hugs its picture instead of
                    // stretching into a tower of empty space.
                    height: math.min(stageH, cardWidth * 1.45),
                    child: _TargetCard(
                      target: target,
                      tint: tint,
                      compact: compact,
                      pulse: _hintPulse,
                      found: _session.resolvedCount,
                      total: _session.targetQueue.length,
                      motion: motion,
                      onTap: () {
                        FeedbackService(SettingsScope.of(context).settings)
                            .tapNow();
                        _announceTarget(force: true);
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(width: gap),
              Expanded(
                child: Center(
                  child: WorldShelfGrid(
                    itemCount: _session.shelfProductIds.length,
                    crossAxisCount: 3,
                    childAspectRatio: layout.aspectRatio,
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final id = _session.shelfProductIds[index];
                      final product = _session.product(id);
                      if (product == null) {
                        return const SizedBox.shrink();
                      }
                      return ProductShelfTile(
                        key: ValueKey(id),
                        product: product,
                        tint: tint,
                        artSize: layout.artSize,
                        selected: id == _hintTargetId,
                        shaking: _shakeId == id,
                        shakeAnimation: _shake,
                        onTap: _session.isComplete ? null : () => _onTap(id),
                      );
                    },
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

/// The wanted product: big picture, its name, and hearts for the round.
class _TargetCard extends StatelessWidget {
  const _TargetCard({
    required this.target,
    required this.tint,
    required this.compact,
    required this.pulse,
    required this.found,
    required this.total,
    required this.motion,
    required this.onTap,
  });

  final WorldProduct? target;
  final Color tint;
  final bool compact;
  final Animation<double> pulse;
  final int found;
  final int total;
  final AppMotion motion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final product = target;
    final title = WorldCopy.of(context, 'world_find_title');
    return Semantics(
      button: true,
      label: product == null
          ? title
          : WorldCopy.product(context, product.id),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: DecoratedBox(
          decoration: marketPanelShellDecoration(tint: tint, radius: 24),
          child: Padding(
            padding: EdgeInsets.all(compact ? 10 : 14),
            child: LayoutBuilder(
              builder: (context, c) {
                final labelBand = compact ? 30.0 : 38.0;
                final heartsBand = compact ? 26.0 : 32.0;
                final titleBand = compact ? 22.0 : 26.0;
                final art = math.max(
                  56.0,
                  math.min(
                    c.maxWidth - 8,
                    c.maxHeight -
                        titleBand -
                        labelBand -
                        heartsBand -
                        (compact ? 16 : 24),
                  ),
                );
                return Column(
                  children: [
                    SizedBox(
                      height: titleBand,
                      child: Row(
                        children: [
                          Icon(
                            Icons.search_rounded,
                            size: compact ? 20 : 22,
                            color: AppColors.ink.withValues(alpha: 0.7),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    color: AppColors.ink.withValues(
                                      alpha: 0.78,
                                    ),
                                  ),
                            ),
                          ),
                          Icon(
                            Icons.volume_up_rounded,
                            size: compact ? 20 : 22,
                            color: tint.withValues(alpha: 0.9),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: product == null
                            ? const SizedBox.shrink()
                            : ScaleTransition(
                                scale: Tween<double>(begin: 1, end: 1.08)
                                    .animate(
                                      CurvedAnimation(
                                        parent: pulse,
                                        curve: Curves.easeInOut,
                                      ),
                                    ),
                                child: AnimatedSwitcher(
                                  duration: motion.isQuiet
                                      ? Duration.zero
                                      : const Duration(milliseconds: 260),
                                  child: ProductArt(
                                    key: ValueKey(product.id),
                                    product: product,
                                    tint: tint,
                                    size: art,
                                    selected: true,
                                  ),
                                ),
                              ),
                      ),
                    ),
                    SizedBox(
                      height: labelBand,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          product == null
                              ? ''
                              : WorldCopy.product(context, product.id),
                          maxLines: 1,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontWeight: FontWeight.w900,
                                color: AppColors.ink.withValues(alpha: 0.9),
                              ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: heartsBand,
                      child: Center(
                        child: RoundHearts(
                          filled: found,
                          total: total,
                          motion: motion,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
