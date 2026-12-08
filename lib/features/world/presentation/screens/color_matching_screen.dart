import 'dart:async';
import 'dart:math' as math;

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
    final compact = metrics?.compact ?? panelHeight < 400;
    const headerSlack = 58.0;
    final itemCount = _session.shelfProductIds.length;
    final footerGuess = compact ? 72.0 : 92.0;
    final playGuessH = math.max(56.0, panelHeight - headerSlack - footerGuess);
    final shelfArt = WorldPlayChrome.colorMatchingShelfArtSize(
      width: panelWidth,
      height: playGuessH,
      itemCount: itemCount < 1 ? 3 : itemCount,
    );
    final swatchSize = compact
        ? (shelfArt * 0.3).clamp(32.0, 48.0)
        : (shelfArt * 0.34).clamp(40.0, 64.0);

    return PlayStage(
      pictureOnly: true,
      picturePadding: const EdgeInsets.fromLTRB(4, 0, 4, 6),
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
                final stageCompact =
                    metrics?.compact ?? constraints.maxHeight < 220;
                const minPlayHeight = 72.0;
                final footerBand = math.min(
                  WorldPlayChrome.colorMatchingFooterBand(
                    compact: stageCompact,
                    swatchDiameter: swatchSize,
                    stageHeight: constraints.maxHeight,
                  ),
                  math.max(0.0, constraints.maxHeight - minPlayHeight),
                );
                final playHeight = constraints.maxHeight - footerBand;
                final artSize = WorldPlayChrome.colorMatchingShelfArtSize(
                  width: constraints.maxWidth,
                  height: playHeight,
                  itemCount: _session.shelfProductIds.length,
                );
                final ids = _session.shelfProductIds;
                return Padding(
                  padding: EdgeInsets.only(bottom: footerBand),
                  child: SizedBox(
                    height: playHeight,
                    width: constraints.maxWidth,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        for (var i = 0; i < ids.length; i++) ...[
                          if (i > 0) const SizedBox(width: 8),
                          Expanded(
                            child: _buildShelfTile(
                              id: ids[i],
                              artSize: artSize,
                              target: target,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildShelfTile({
    required String id,
    required double artSize,
    required Color target,
  }) {
    final product = _session.product(id);
    if (product == null) {
      return const SizedBox.shrink();
    }
    final found = _session.isFound(id);
    return ProductShelfTile(
      key: ValueKey('color-shelf-$id'),
      product: product,
      tint: target,
      artSize: artSize,
      selected: _hintMatchingIds?.contains(id) ?? false,
      dimmed: found,
      shaking: _shakeId == id,
      shakeAnimation: _shake,
      onTap: found ? null : () => _onTap(id),
    );
  }
}
