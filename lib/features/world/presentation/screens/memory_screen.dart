import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/accessibility/settings_scope.dart';
import '../../../../core/theme/app_motion.dart';
import '../../../../domain/models/play_mode.dart';
import '../../../../features/game/play_toys.dart';
import '../../../../shared/navigation/play_screen_audio.dart';
import '../../../../shared/services/feedback_service.dart';
import '../../../../shared/widgets/play_card.dart' show fitCardGrid;
import '../../../../shared/widgets/play_stage.dart';
import '../../data/world_catalog.dart';
import '../../domain/models/world_game_mode.dart';
import '../../domain/game/memory_session.dart';
import '../../domain/world_play_rules.dart';
import '../../domain/world_voice.dart';
import '../../l10n/world_copy.dart';
import '../widgets/memory_card_back.dart';
import '../widgets/world_play_chrome.dart';

class MemoryScreen extends StatefulWidget {
  const MemoryScreen({super.key, required this.categoryId});

  final String categoryId;

  @override
  State<MemoryScreen> createState() => _MemoryScreenState();
}

class _MemoryScreenState extends State<MemoryScreen> {
  late MemorySession _session;
  var _burstTick = 0;
  var _sessionReady = false;

  MemorySession _newSession() {
    final difficulty = SettingsScope.of(context).settings.difficulty;
    return MemorySession.newRound(
      categoryId: widget.categoryId,
      pairCount: WorldPlayRules.memoryPairCount(difficulty),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_sessionReady) {
      return;
    }
    _sessionReady = true;
    _session = _newSession();
  }

  @override
  void dispose() {
    PlayScreenAudio.stop();
    super.dispose();
  }

  Future<void> _onCardTap(int index) async {
    if (_session.isLocked || _session.isComplete) {
      return;
    }
    final feedback = FeedbackService(SettingsScope.of(context).settings);
    final outcome = _session.tap(index);
    switch (outcome) {
      case MemoryTapOutcome.ignored:
        return;
      case MemoryTapOutcome.revealed:
        feedback.tapNow();
        setState(() {});
        final product = _session.productAt(index);
        if (product != null) {
          unawaited(WorldVoice.sayProductName(context, product.id));
        }
        return;
      case MemoryTapOutcome.match:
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
                _session = _session.nextRound(
                  pairCount: WorldPlayRules.memoryPairCount(
                    SettingsScope.of(context).settings.difficulty,
                  ),
                );
                _burstTick = 0;
              });
            },
          );
        }
        return;
      case MemoryTapOutcome.mismatch:
        feedback.tapNow();
        setState(() {});
        final anchor = _session.firstIndex;
        final anchorProduct =
            anchor == null ? null : _session.productAt(anchor);
        unawaited(
          WorldVoice.hintMemoryPair(context, anchorProduct?.id),
        );
        final peek = WorldPlayRules.memoryMismatchPeek(
          SettingsScope.of(context).settings.difficulty,
        );
        await Future<void>.delayed(peek);
        if (!mounted) {
          return;
        }
        await feedback.gentleMiss();
        setState(() => _session.resolveMismatch());
        return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    final category = WorldCatalog.categoryById(widget.categoryId);
    final tint = category?.themeColor ?? Theme.of(context).colorScheme.primary;
    final count = _session.cardProductIds.length;

    return PlayStage(
      pictureOnly: true,
      picturePadding: WorldPlayChrome.picturePadding,
      backdrop: WorldPlayChrome.backdrop(
        context,
        widget.categoryId,
        playMode: PlayMode.match,
        gameMode: WorldGameModeId.memory,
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
      footer: const [],
      // Every card on screen at once: the whole point of the game is seeing
      // where things are, so the grid must never scroll.
      child: LayoutBuilder(
        builder: (context, constraints) {
          const gap = 8.0;
          final grid = fitCardGrid(
            count: count,
            width: constraints.maxWidth - 8,
            height: constraints.maxHeight - 8,
            gap: gap,
            minColumns: 3,
            maxColumns: 5,
          );
          final extent = grid.cardWidth;
          final radius = (extent * 0.2).clamp(14.0, 30.0);

          Widget card(int index) {
            final faceUp = _session.isFaceUp(index);
            final product = _session.productAt(index);
            return SizedBox(
              width: extent,
              height: extent,
              child: Semantics(
                button: true,
                label: faceUp && product != null
                    ? WorldCopy.product(context, product.id)
                    : null,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => _onCardTap(index),
                    borderRadius: BorderRadius.circular(radius),
                    child: Center(
                      child: MemoryPlayCard(
                        extent: extent,
                        tint: tint,
                        faceUp: faceUp,
                        product: product,
                        matched: _session.isMatched(index),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }

          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var r = 0; r < grid.rows; r++) ...[
                  if (r > 0) const SizedBox(height: gap),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var c = 0; c < grid.columns; c++)
                        if (r * grid.columns + c < count) ...[
                          if (c > 0) const SizedBox(width: gap),
                          card(r * grid.columns + c),
                        ],
                    ],
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
