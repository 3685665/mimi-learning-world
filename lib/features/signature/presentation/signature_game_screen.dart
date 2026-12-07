import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/accessibility/settings_scope.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/l10n/l10n_lookup.dart';
import '../../../core/l10n/learn_copy.dart';
import '../../../core/progress/progress_scope.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/play_typography.dart';
import '../../../data/catalogs/game_catalog.dart';
import '../../../domain/game/play_session.dart';
import '../../../domain/game/quiz_session.dart';
import '../../../domain/models/game_item.dart';
import '../../../domain/models/play_mode.dart';
import '../../../domain/models/signature_game_mode.dart';
import '../../../shared/navigation/play_screen_audio.dart';
import '../../../shared/services/feedback_service.dart';
import '../../../shared/services/learn_voice.dart';
import '../../../shared/services/victory_flow.dart';
import '../../../shared/widgets/home_atmosphere.dart';
import '../../../shared/widgets/play_stage.dart';
import '../../game/match_art_layout.dart';
import '../../game/play_toys.dart';
import '../../game/wooden_board.dart';
import '../../world/data/world_catalog.dart';
import '../../world/l10n/world_copy.dart';
import '../../world/data/world_backgrounds.dart';
import '../../world/presentation/widgets/market_scene_backdrop.dart';
import '../../world/presentation/widgets/product_shelf_tile.dart';
import '../../world/presentation/widgets/world_play_chrome.dart';
import 'widgets/group_photo_stage.dart';

/// Picture Word, Group Photo, Word Sticker — each with distinct rules.
class SignatureGameScreen extends StatefulWidget {
  const SignatureGameScreen({
    super.key,
    required this.categoryId,
    required this.mode,
  });

  final String categoryId;
  final SignatureGameModeId mode;

  @override
  State<SignatureGameScreen> createState() => _SignatureGameScreenState();
}

class _SignatureGameScreenState extends State<SignatureGameScreen> {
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
    _session = QuizSession.startForSignature(
      items: GameCatalog.byId(widget.categoryId).items,
      categoryId: widget.categoryId,
      mode: widget.mode,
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
    final question = _session.current;
    if (!question.listen) {
      return;
    }
    final generation = ++_promptGeneration;
    PlayScreenAudio.handoff();
    final settings = SettingsScope.of(context).settings;
    final l10n = AppLocalizations.of(context);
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
        _wrongPickId = null;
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

  String _promptText(AppLocalizations l10n, QuizQuestion question) {
    return LearnCopy.of(
      context,
      question.promptKey,
      name: localizeItem(l10n, question.correctId),
    );
  }

  Widget _buildHero({
    required BuildContext context,
    required QuizQuestion question,
    required AppLocalizations l10n,
    required double height,
    required Color tint,
  }) {
    final correctId = question.correctId;
    final name = localizeItem(l10n, correctId);

    return switch (widget.mode) {
      SignatureGameModeId.pictureWord => ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          WorldCatalog.pictureWordSceneAsset(widget.categoryId, correctId),
          fit: BoxFit.cover,
          width: double.infinity,
          height: height,
        ),
      ),
      SignatureGameModeId.groupPhoto => const SizedBox.shrink(),
      SignatureGameModeId.wordSticker => Center(
        child: _WordSticker(label: name, tint: tint),
      ),
    };
  }

  Widget _buildOptions({
    required BuildContext context,
    required List<GameItem> options,
    required AppLocalizations l10n,
    required double artSize,
    required Color tint,
    required AppMotion motion,
  }) {
    if (widget.mode == SignatureGameModeId.pictureWord) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final item in options)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: SweetTap(
                  motion: motion,
                  onTap: () => _onPick(item.id),
                  child: WiggleOnTick(
                    tick: _wrongPickId == item.id ? _wrongTick : 0,
                    motion: motion,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: _wrongPickId == item.id
                            ? const Color(0xFFFFE0E0)
                            : Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: WoodenColors.grooveDeep.withValues(alpha: 0.2),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: WoodenColors.grooveDeep.withValues(
                              alpha: 0.12,
                            ),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 12,
                          ),
                          child: Text(
                            localizeItem(l10n, item.id),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: context.playType.itemLabel.copyWith(
                              fontWeight: FontWeight.w700,
                              color: WoodenColors.grooveDeep.withValues(
                                alpha: 0.92,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final item in options)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ProductShelfTile(
                key: ValueKey('sig-$_wrongTick-${item.id}'),
                product: WorldCatalog.categoryById(
                  widget.categoryId,
                )!.products.firstWhere(
                  (p) => p.id == item.id,
                ),
                tint: tint,
                artSize: artSize,
                selected: _wrongPickId == item.id,
                onTap: () => _onPick(item.id),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = SettingsScope.of(context).settings;
    final motion = AppMotion.fromSettings(settings);
    final category = GameCatalog.byId(widget.categoryId);
    final title = WorldCopy.of(context, widget.mode.localizationKey);
    final tint = WorldCatalog.categoryById(widget.categoryId)!.themeColor;
    final showHearAgain =
        !_session.isComplete && widget.mode == SignatureGameModeId.groupPhoto;
    final groupPhotoMode = widget.mode == SignatureGameModeId.groupPhoto;

    final signatureBackdrop = groupPhotoMode
        ? [
            MarketSceneBackdrop(
              kind: MarketBackdropKind.gameplay,
              motion: motion,
              categoryId: category.id,
              assetPath: WorldBackgrounds.signatureGameAsset(
                categoryId: category.id,
                sceneId: 'group_photo',
              ),
            ),
          ]
        : null;

    return PlayStage(
      pictureOnly: true,
      picturePadding: const EdgeInsets.fromLTRB(4, 0, 4, 24),
      backdrop: signatureBackdrop ??
          WorldPlayChrome.backdrop(
            context,
            category.id,
            playMode: PlayMode.listen,
          ),
      overlay: const [],
      leading: const StageBackButton(),
      actions: _session.isComplete
          ? const []
          : [
              if (showHearAgain)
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
          : groupPhotoMode
              ? _GroupPhotoRound(
                  title: title,
                  prompt: _promptText(l10n, _session.current),
                  motion: motion,
                  categoryId: widget.categoryId,
                  targetItemId: _session.current.correctId,
                  wrongPersonId: _wrongPickId,
                  wrongTick: _wrongTick,
                  onTapPerson: _onPick,
                )
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final question = _session.current;
                    final options = question.options;
                    final heroFraction = switch (widget.mode) {
                      SignatureGameModeId.wordSticker => 0.28,
                      SignatureGameModeId.pictureWord => 0.38,
                      SignatureGameModeId.groupPhoto => 0.78,
                    };
                    final heroH = constraints.maxHeight * heroFraction;
                    const promptBand = 40.0;
                    final art = MatchArtLayout.listenArtSize(
                      width: constraints.maxWidth,
                      height: math.max(
                        constraints.maxHeight - heroH - promptBand - 16,
                        MatchArtLayout.minArt,
                      ),
                      optionCount: options.length,
                    );

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            title,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        SizedBox(
                          height: heroH,
                          child: _buildHero(
                            context: context,
                            question: question,
                            l10n: l10n,
                            height: heroH,
                            tint: tint,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _promptText(l10n, question),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          style: context.playType.prompt,
                        ),
                        const SizedBox(height: 8),
                        Expanded(
                          child: _buildOptions(
                            context: context,
                            options: options,
                            l10n: l10n,
                            artSize: art,
                            tint: tint,
                            motion: motion,
                          ),
                        ),
                      ],
                    );
                  },
                ),
    );
  }
}

class _GroupPhotoRound extends StatelessWidget {
  const _GroupPhotoRound({
    required this.title,
    required this.prompt,
    required this.motion,
    required this.categoryId,
    required this.targetItemId,
    required this.wrongPersonId,
    required this.wrongTick,
    required this.onTapPerson,
  });

  final String title;
  final String prompt;
  final AppMotion motion;
  final String categoryId;
  final String targetItemId;
  final String? wrongPersonId;
  final int wrongTick;
  final Future<void> Function(String itemId) onTapPerson;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
          child: Text(
            prompt,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: context.playType.prompt,
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
            child: GroupPhotoStage(
              categoryId: categoryId,
              motion: motion,
              targetItemId: targetItemId,
              onTapPerson: (id) => onTapPerson(id),
              wrongPersonId: wrongPersonId,
              wrongTick: wrongTick,
            ),
          ),
        ),
      ],
    );
  }
}

class _WordSticker extends StatelessWidget {
  const _WordSticker({required this.label, required this.tint});

  final String label;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.04,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: tint.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: tint.withValues(alpha: 0.7), width: 2),
          boxShadow: [
            BoxShadow(
              color: tint.withValues(alpha: 0.35),
              blurRadius: 10,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: context.playType.prompt.copyWith(
              fontSize: (context.playType.prompt.fontSize ?? 18) + 6,
              fontWeight: FontWeight.w900,
              color: WoodenColors.grooveDeep,
            ),
          ),
        ),
      ),
    );
  }
}
