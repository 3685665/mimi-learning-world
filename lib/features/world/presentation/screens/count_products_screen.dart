import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/accessibility/settings_scope.dart';
import '../../../../core/theme/app_motion.dart';
import '../../../../domain/models/play_mode.dart';
import '../../../../features/game/play_toys.dart';
import '../../../../shared/navigation/play_screen_audio.dart';
import '../../../../shared/services/feedback_service.dart';
import '../../../../shared/widgets/play_stage.dart';
import '../../data/world_catalog.dart';
import '../../domain/game/count_products_session.dart';
import '../../domain/world_voice.dart';
import '../../domain/models/world_game_mode.dart';
import '../../l10n/world_copy.dart';
import '../widgets/market_panel_chrome.dart';
import '../widgets/product_art.dart';
import '../widgets/world_play_chrome.dart';

class CountProductsScreen extends StatefulWidget {
  const CountProductsScreen({super.key, required this.categoryId});

  final String categoryId;

  @override
  State<CountProductsScreen> createState() => _CountProductsScreenState();
}

class _CountProductsScreenState extends State<CountProductsScreen> {
  late CountProductsSession _session;
  var _burstTick = 0;
  String? _wrongChoice;

  @override
  void initState() {
    super.initState();
    _session = CountProductsSession.newRound(categoryId: widget.categoryId);
  }

  @override
  void dispose() {
    PlayScreenAudio.stop();
    super.dispose();
  }

  Future<void> _pick(int value) async {
    final feedback = FeedbackService(SettingsScope.of(context).settings);
    if (_session.answered) {
      feedback.tapNow();
      return;
    }
    feedback.tapNow();
    final ok = _session.answer(value);
    if (ok) {
      unawaited(feedback.playSuccessSound());
      unawaited(feedback.success());
      setState(() => _burstTick++);
      final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
      await WorldPlayChrome.celebrateRoundAndAdvance(
        context,
        motion: motion,
        onAdvance: () {
          if (!mounted) {
            return;
          }
          setState(() {
            _session = _session.nextRound();
            _wrongChoice = null;
            _burstTick = 0;
          });
        },
      );
      return;
    }
    setState(() => _wrongChoice = '$value');
    await feedback.gentleMiss();
    if (!mounted) {
      return;
    }
    unawaited(WorldVoice.hintCountTarget(context, _session.displayCount));
    if (mounted) {
      setState(() => _wrongChoice = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    final category = WorldCatalog.categoryById(widget.categoryId);
    final tint = category?.themeColor ?? Theme.of(context).colorScheme.primary;
    final product = _session.product;

    return PlayStage(
      pictureOnly: true,
      picturePadding: WorldPlayChrome.picturePadding,
      backdrop: WorldPlayChrome.backdrop(
        context,
        widget.categoryId,
        playMode: PlayMode.listen,
        gameMode: WorldGameModeId.countProducts,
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
        Text(
          WorldCopy.of(context, 'world_pick_number'),
          style: Theme.of(context).textTheme.titleSmall,
        ),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final n in _session.choices)
              CandyActionButton(
                label: '$n',
                filled: _wrongChoice != '$n',
                onPressed: _session.isComplete ? null : () => _pick(n),
              ),
          ],
        ),
      ],
      child: product == null
          ? const SizedBox.shrink()
          : LayoutBuilder(
              builder: (context, constraints) {
                const gap = 10.0;
                final footer = WorldPlayChrome.countFooterReserve;
                final artSize = WorldPlayChrome.countDisplayArtSize(
                  width: constraints.maxWidth,
                  height: constraints.maxHeight,
                  displayCount: _session.displayCount,
                  footerReserve: footer,
                );
                final grid = Wrap(
                  alignment: WrapAlignment.center,
                  spacing: gap,
                  runSpacing: gap,
                  children: List.generate(
                    _session.displayCount,
                    (_) =>
                        ProductArt(product: product, tint: tint, size: artSize),
                  ),
                );
                // The things to count sit on a plain tray: the painted
                // produce in the backdrop must never be mistaken for one
                // more banana.
                return Padding(
                  padding: EdgeInsets.only(bottom: footer),
                  child: Center(
                    child: Container(
                      constraints: BoxConstraints(
                        maxWidth: constraints.maxWidth,
                        maxHeight: constraints.maxHeight - footer,
                      ),
                      padding: const EdgeInsets.all(14),
                      decoration: marketPanelShellDecoration(
                        tint: tint,
                        radius: 28,
                      ),
                      child: ClipRect(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.center,
                          child: grid,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
