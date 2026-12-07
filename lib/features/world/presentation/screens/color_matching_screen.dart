import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/accessibility/settings_scope.dart';
import '../../../../core/theme/app_motion.dart';
import '../../../../domain/models/play_mode.dart';
import '../../../../features/game/play_toys.dart';
import '../../../../shared/navigation/play_screen_audio.dart';
import '../../../../shared/services/feedback_service.dart';
import '../../../../shared/widgets/play_stage.dart';
import '../../domain/game/color_matching_session.dart';
import '../../domain/models/world_game_mode.dart';
import '../../domain/world_voice.dart';
import '../../l10n/world_copy.dart';
import '../widgets/market_cute_icons.dart';
import '../widgets/product_shelf_tile.dart';
import '../widgets/world_play_chrome.dart';
import '../widgets/world_shelf_grid.dart';

class ColorMatchingScreen extends StatefulWidget {
  const ColorMatchingScreen({super.key, required this.categoryId});

  final String categoryId;

  @override
  State<ColorMatchingScreen> createState() => _ColorMatchingScreenState();
}

class _ColorMatchingScreenState extends State<ColorMatchingScreen>
    with TickerProviderStateMixin {
  late ColorMatchingSession _session;
  var _burstTick = 0;
  String? _shakeId;
  Set<String>? _hintMatchingIds;
  late AnimationController _shake;
  late AnimationController _hintPulse;

  @override
  void initState() {
    super.initState();
    _session = ColorMatchingSession.newRound(categoryId: widget.categoryId);
    _shake = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _hintPulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
  }

  @override
  void dispose() {
    PlayScreenAudio.stop();
    _shake.dispose();
    _hintPulse.dispose();
    super.dispose();
  }

  Future<void> _onTap(String id) async {
    final feedback = FeedbackService(SettingsScope.of(context).settings);
    if (_session.isFound(id)) {
      feedback.tapNow();
      return;
    }
    if (_session.tap(id)) {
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
          },
        );
      }
      return;
    }
    await feedback.gentleMiss();
    if (!mounted) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    if (settings.hintsEnabled) {
      unawaited(WorldVoice.hintPickColor(context));
      setState(() {
        _shakeId = id;
        _hintMatchingIds = {
          for (final matchId in _session.matchingIds)
            if (!_session.isFound(matchId)) matchId,
        };
      });
      await _shake.forward(from: 0);
      await _hintPulse.forward(from: 0);
    } else {
      setState(() => _shakeId = id);
      await _shake.forward(from: 0);
    }
    if (mounted) {
      setState(() {
        _shakeId = null;
        _hintMatchingIds = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    final target = _session.targetColor;
    final metrics = StageMetrics.maybeOf(context);
    final panelWidth = metrics?.stageWidth ?? MediaQuery.sizeOf(context).width;
    final panelHeight = metrics?.size.height ?? MediaQuery.sizeOf(context).height;
    const headerSlack = 58.0;
    final itemCount = _session.shelfProductIds.length;
    final shelfLayout = WorldPlayChrome.findProductShelfLayout(
      width: panelWidth,
      height: panelHeight - headerSlack,
      itemCount: itemCount < 1 ? 3 : itemCount,
      footerReserve: 0,
    );
    final swatchSize = (shelfLayout.artSize * 0.34).clamp(44.0, 88.0);

    return PlayStage(
      pictureOnly: true,
      picturePadding: WorldPlayChrome.picturePadding,
      backdrop: WorldPlayChrome.backdrop(
        context,
        widget.categoryId,
        playMode: PlayMode.color,
        gameMode: WorldGameModeId.colorMatching,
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
      footer: [
        if (!_session.isComplete)
          ScaleTransition(
            scale: Tween<double>(begin: 1, end: 1.08).animate(
              CurvedAnimation(parent: _hintPulse, curve: Curves.easeInOut),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MarketCutePaletteIcon(
                  size: (swatchSize * 0.42).clamp(28.0, 40.0),
                  highlight: target,
                ),
                const SizedBox(width: 8),
                Text(
                  WorldCopy.of(context, 'world_pick_color'),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(width: 10),
                Container(
                  width: swatchSize,
                  height: swatchSize,
                  decoration: BoxDecoration(
                    color: target,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: target.withValues(alpha: 0.45),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
      child: !_session.isPlayable
          ? Center(
              child: Text(
                WorldCopy.of(context, 'world_try_again'),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                const footerClearance = 88.0;
                final shelfHeight =
                    (constraints.maxHeight - footerClearance).clamp(72.0, 520.0);
                final layout = WorldPlayChrome.findProductShelfLayout(
                  width: constraints.maxWidth,
                  height: shelfHeight,
                  itemCount: _session.shelfProductIds.length,
                  footerReserve: 0,
                );
                return Align(
                  alignment: Alignment.topCenter,
                  child: SizedBox(
                    height: shelfHeight,
                    child: WorldShelfGrid(
                      itemCount: _session.shelfProductIds.length,
                      crossAxisCount: 3,
                      childAspectRatio: layout.aspectRatio,
                      shrinkWrap: true,
                      scrollPhysics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(6, 4, 6, 8),
                      itemBuilder: (context, index) {
                        final id = _session.shelfProductIds[index];
                        final product = _session.product(id);
                        if (product == null) {
                          return const SizedBox.shrink();
                        }
                        final found = _session.isFound(id);
                        return ProductShelfTile(
                          key: ValueKey(id),
                          product: product,
                          tint: target,
                          artSize: layout.artSize,
                          selected: _hintMatchingIds?.contains(id) ?? false,
                          dimmed: found,
                          shaking: _shakeId == id,
                          shakeAnimation: _shake,
                          onTap: found ? null : () => _onTap(id),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
