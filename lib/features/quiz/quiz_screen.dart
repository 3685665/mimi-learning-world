import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/l10n/l10n_lookup.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/progress/progress_scope.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/play_typography.dart';
import '../../data/catalogs/game_catalog.dart';
import '../../domain/game/play_session.dart';
import '../../domain/game/quiz_session.dart';
import '../../domain/models/play_mode.dart';
import '../../shared/navigation/play_screen_audio.dart';
import '../../shared/services/feedback_service.dart';
import '../../shared/services/learn_voice.dart';
import '../../shared/services/victory_flow.dart';
import '../../shared/widgets/home_atmosphere.dart';
import '../../shared/widgets/play_stage.dart';
import '../world/presentation/widgets/world_play_chrome.dart';
import '../game/match_art_layout.dart';
import '../game/play_toys.dart';
import '../game/wooden_board.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.categoryId,
    this.promoCapture = false,
  });

  final String categoryId;
  final bool promoCapture;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late QuizSession _session;
  var _started = false;
  var _advancing = false;
  var _promptGeneration = 0;
  var _wrongTick = 0;
  String? _wrongPickId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) {
      return;
    }
    _started = true;
    _session = QuizSession.start(
      items: GameCatalog.byId(widget.categoryId).items,
      questionCount: PlaySession.standardLength,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _prompt();
      }
    });
  }

  @override
  void dispose() {
    PlayScreenAudio.stop();
    super.dispose();
  }

  Future<void> _prompt() async {
    if (_session.isComplete || _advancing) {
      return;
    }
    final generation = ++_promptGeneration;
    PlayScreenAudio.handoff();
    final settings = SettingsScope.of(context).settings;
    final l10n = AppLocalizations.of(context);
    final question = _session.current;
    final name = localizeItem(l10n, question.correctId);

    await LearnVoice.sayName(
      settings: settings,
      localeCode: settings.localeCode,
      itemId: question.correctId,
      name: name,
    );
    if (generation != _promptGeneration || !mounted) {
      return;
    }
  }

  Future<void> _onPick(String itemId) async {
    if (_session.isComplete || _advancing) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    final feedback = FeedbackService(settings);
    final l10n = AppLocalizations.of(context);
    final progress = ProgressScope.maybeOf(context);
    if (_session.answer(itemId)) {
      setState(() {
        _session = _session.markCorrect();
        _advancing = true;
      });
      await progress?.collect(itemId);
      await progress?.noteCorrect();
      if (!mounted) {
        return;
      }
      await VictoryFlow.celebrateAndContinue(
        context: context,
        finalRound: _session.index >= _session.totalCount - 1,
        onContinue: () async {
          if (!mounted) {
            return;
          }
          final advanced = _session.advance();
          setState(() => _session = advanced);
          if (advanced.isComplete) {
            await progress?.markQuiz(widget.categoryId);
            if (mounted) {
              Navigator.of(context).pop();
            }
            return;
          }
          setState(() => _advancing = false);
          if (!mounted) {
            return;
          }
          await _prompt();
        },
      );
      if (mounted) {
        setState(() => _advancing = false);
      }
      return;
    }
    final hint = LearnCopy.of(
      context,
      'hintPlace',
      name: localizeItem(l10n, _session.current.correctId),
    );
    setState(() {
      _wrongPickId = itemId;
      _wrongTick += 1;
    });
    await feedback.gentleMiss();
    await progress?.noteMiss();
    await LearnVoice.sayText(
      settings: settings,
      localeCode: settings.localeCode,
      text: hint,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = SettingsScope.of(context).settings;
    final motion = AppMotion.fromSettings(settings);
    final category = GameCatalog.byId(widget.categoryId);

    final promo = widget.promoCapture;

    return PlayStage(
      pictureOnly: true,
      promoCapture: promo,
      picturePadding: promo
          ? EdgeInsets.zero
          : const EdgeInsets.fromLTRB(4, 0, 4, 24),
      backdrop: WorldPlayChrome.backdrop(
        context,
        category.id,
        playMode: PlayMode.listen,
      ),
      overlay: const [],
      leading: promo ? null : const StageBackButton(),
      actions: promo || _session.isComplete
          ? const []
          : [
              StageButton(
                tooltip: LearnCopy.of(context, 'hearAgain'),
                icon: Icons.volume_up_rounded,
                onPressed: _prompt,
              ),
            ],
      child: _session.isComplete
          ? Center(
              child: SweetPopIn(
                motion: motion,
                child: Icon(
                  Icons.stars_rounded,
                  size: 96,
                  color: const Color(0xFFE6C25A).withValues(alpha: 0.9),
                ),
              ),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final options = _session.current.options;
                final count = options.length;
                final gap = MatchArtLayout.gap;
                final question = _session.current;
                final prompt = LearnCopy.of(
                  context,
                  question.promptKey,
                  name: localizeItem(l10n, question.correctId),
                );

                const promptBand = 44.0;
                final art = MatchArtLayout.listenArtSize(
                  width: constraints.maxWidth,
                  height: math.max(
                    constraints.maxHeight - promptBand,
                    MatchArtLayout.minArt,
                  ),
                  optionCount: count,
                  promo: promo,
                );
                final cell = MatchArtMetrics.cellExtent(art);

                return Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.center,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: constraints.maxWidth,
                        maxHeight: constraints.maxHeight,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                            child: Text(
                              prompt,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: context.playType.prompt,
                            ),
                          ),
                          Wrap(
                            spacing: gap,
                            runSpacing: gap,
                            alignment: WrapAlignment.center,
                            children: [
                              for (final (index, option) in options.indexed)
                                SweetPopIn(
                                  key: ValueKey('${_session.index}-$index'),
                                  motion: motion,
                                  delay: Duration(milliseconds: 90 * index),
                                  child: WiggleOnTick(
                                    tick: _wrongPickId == option.id
                                        ? _wrongTick
                                        : 0,
                                    motion: motion,
                                    child: SweetTap(
                                      motion: motion,
                                      onTap: () => _onPick(option.id),
                                      child: SizedBox(
                                        width: cell,
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            MatchFloatingArt(
                                              itemId: option.id,
                                              size: art,
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              localizeItem(l10n, option.id),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.center,
                                              style: context
                                                  .playType.itemLabel
                                                  .copyWith(
                                                color: WoodenColors.grooveDeep
                                                    .withValues(alpha: 0.9),
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
