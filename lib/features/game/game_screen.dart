import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/l10n/l10n_lookup.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/progress/progress_scope.dart';
import '../../core/theme/app_motion.dart';
import '../../data/catalogs/game_catalog.dart';
import '../../domain/game/matching_session.dart';
import '../../domain/game/play_session.dart';
import '../../domain/models/difficulty.dart';
import '../../domain/models/game_item.dart';
import '../../domain/models/play_mode.dart';
import '../../shared/navigation/play_screen_audio.dart';
import '../../shared/services/feedback_service.dart';
import '../../shared/services/learn_voice.dart';
import '../../shared/services/victory_flow.dart';
import '../../shared/widgets/play_stage.dart';
import '../world/presentation/widgets/world_play_chrome.dart';
import 'match_art_layout.dart';
import 'play_toys.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({
    super.key,
    required this.categoryId,
    this.promoCapture = false,
  });

  final String categoryId;
  final bool promoCapture;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late MatchingSession _session;
  String? _selectedId;
  String? _hintTargetId;
  int _shakeTick = 0;
  String? _shakeSlotId;
  int _placeTick = 0;
  String? _lastPlacedId;
  bool _initializedFromContext = false;
  String? _speechOverride;
  var _advancing = false;

  void _startSession() {
    final settings = SettingsScope.of(context).settings;
    final category = GameCatalog.byId(widget.categoryId);
    final itemsPerRound = DifficultyRules.itemsPerRound(settings.difficulty);
    final queue = PlaySession.buildItemQueue(
      category.items,
      length: PlaySession.matchSessionLength(itemsPerRound),
      itemsPerRound: itemsPerRound,
    );
    _session = MatchingSession.start(
      allItems: queue,
      itemsPerRound: itemsPerRound,
    );
    _selectedId = null;
    _hintTargetId = null;
    _placeTick = 0;
    _lastPlacedId = null;
    _speechOverride = _introLine();
  }

  String _introLine() {
    final settings = SettingsScope.of(context).settings;
    final presentation = DifficultyRules.presentation(settings.difficulty);
    return switch (presentation) {
      MatchPresentation.silhouette => LearnCopy.of(context, 'silhouetteHint'),
      MatchPresentation.labeled => LearnCopy.of(context, 'howToMatch'),
      MatchPresentation.listen => LearnCopy.of(context, 'listenHint'),
    };
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initializedFromContext) {
      _initializedFromContext = true;
      _startSession();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        _speakIntro();
      });
    }
  }

  /// [speakDirections] — silhouette / labeled intro; once per game, not each round.
  Future<void> _speakIntro({bool speakDirections = true}) async {
    PlayScreenAudio.supersedeSpeech();
    final settings = SettingsScope.of(context).settings;
    if (speakDirections) {
      await LearnVoice.sayText(
        settings: settings,
        localeCode: settings.localeCode,
        text: _introLine(),
      );
    }
    if (DifficultyRules.presentation(settings.difficulty) ==
        MatchPresentation.listen) {
      await _speakCurrentTarget();
    }
  }

  Future<void> _speakCurrentTarget() async {
    if (_session.unplacedInRound.isEmpty) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    final l10n = AppLocalizations.of(context);
    final item = _session.currentRoundItems.firstWhere(
      (candidate) => !_session.placedIds.contains(candidate.id),
    );
    await LearnVoice.sayName(
      settings: settings,
      localeCode: settings.localeCode,
      itemId: item.id,
      name: localizeItem(l10n, item.id),
    );
  }

  @override
  void dispose() {
    PlayScreenAudio.stop();
    super.dispose();
  }

  Future<void> _onDrop(GameItem item, String targetId) async {
    if (_advancing) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    final l10n = AppLocalizations.of(context);
    final progress = ProgressScope.maybeOf(context);
    final feedback = FeedbackService(settings);
    final outcome = _session.evaluate(item.id, targetId);
    if (outcome == PlacementOutcome.correct) {
      final name = localizeItem(l10n, item.id);
      setState(() {
        _session = _session.placeCorrect(item.id);
        _selectedId = null;
        _hintTargetId = null;
        _placeTick += 1;
        _lastPlacedId = item.id;
        _speechOverride = name;
        if (_session.isComplete || _session.isRoundComplete) {
          _advancing = true;
        }
      });
      await progress?.collect(item.id);
      await progress?.noteCorrect();

      if (_session.isComplete || _session.isRoundComplete) {
        if (!mounted) {
          return;
        }
        final motion = AppMotion.fromSettings(settings);
        await VictoryFlow.celebrateAndContinue(
          context: context,
          motion: motion,
          finalRound: _session.isComplete,
          onContinue: () async {
            if (!mounted) {
              return;
            }
            if (_session.isComplete) {
              await progress?.markMatch(widget.categoryId);
              if (mounted) {
                Navigator.of(context).pop();
              }
              return;
            }
            setState(() {
              _session = _session.advanceRound();
              _selectedId = null;
              _hintTargetId = null;
              _placeTick = 0;
              _lastPlacedId = null;
              _speechOverride = null;
              _advancing = false;
            });
            await _speakIntro(speakDirections: false);
          },
        );
        if (mounted && !_session.isComplete) {
          setState(() => _advancing = false);
        }
        return;
      }

      await feedback.success();
      await feedback.playSuccessSound();
      await LearnVoice.sayLesson(
        settings: settings,
        localeCode: settings.localeCode,
        itemId: item.id,
        name: name,
      );
      if (DifficultyRules.presentation(settings.difficulty) ==
          MatchPresentation.listen) {
        await _speakCurrentTarget();
      }
      return;
    }
    if (outcome == PlacementOutcome.incorrect) {
      final hint = LearnCopy.of(
        context,
        'hintPlace',
        name: localizeItem(l10n, item.id),
      );
      await feedback.gentleMiss();
      await progress?.noteMiss();
      setState(() {
        _shakeSlotId = targetId;
        _shakeTick += 1;
        _speechOverride = hint;
        if (settings.hintsEnabled) {
          _hintTargetId = item.id;
        }
      });
      await LearnVoice.sayText(
        settings: settings,
        localeCode: settings.localeCode,
        text: hint,
      );
    }
  }

  void _onItemTap(GameItem item) {
    FeedbackService(SettingsScope.of(context).settings).tap();
    setState(() {
      _selectedId = _selectedId == item.id ? null : item.id;
    });
    final settings = SettingsScope.of(context).settings;
    final l10n = AppLocalizations.of(context);
    LearnVoice.sayName(
      settings: settings,
      localeCode: settings.localeCode,
      itemId: item.id,
      name: localizeItem(l10n, item.id),
    );
  }

  Future<void> _onTargetTap(String targetId) async {
    if (_selectedId == null) {
      return;
    }
    final item = _session.currentRoundItems.firstWhere(
      (candidate) => candidate.id == _selectedId,
    );
    await _onDrop(item, targetId);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = SettingsScope.of(context).settings;
    final motion = AppMotion.fromSettings(settings);
    final scale = DifficultyRules.targetScale(settings.difficulty);
    final presentation = DifficultyRules.presentation(settings.difficulty);
    final silhouette = presentation == MatchPresentation.silhouette;
    final roundItems = _session.currentRoundItems;
    final roundFilled = roundItems
        .where((item) => _session.placedIds.contains(item.id))
        .length;

    // Keep the full board while celebrating; avoid a one-frame collapse on
    // the last placement (especially the final match completion).
    final playing = _advancing ||
        (!_session.isComplete && !_session.isRoundComplete);

    void restart() {
      setState(_startSession);
      _speakIntro();
    }

    void showHint() {
      final item = _session.currentRoundItems.firstWhere(
      (candidate) => !_session.placedIds.contains(candidate.id),
    );
      setState(() {
        _hintTargetId = item.id;
        _speechOverride = LearnCopy.of(
          context,
          'hintPlace',
          name: localizeItem(l10n, item.id),
        );
      });
      LearnVoice.sayText(
        settings: settings,
        localeCode: settings.localeCode,
        text: _speechOverride!,
      );
    }

    final promo = widget.promoCapture;

    return PlayStage(
      pictureOnly: true,
      promoCapture: promo,
      picturePadding: promo
          ? EdgeInsets.zero
          : const EdgeInsets.fromLTRB(4, 0, 4, 24),
      backdrop: WorldPlayChrome.backdrop(
        context,
        widget.categoryId,
        playMode: PlayMode.match,
      ),
      overlay: const [],
      leading: promo ? null : const StageBackButton(),
      actions: promo
          ? const []
          : [
              StageButton(
                tooltip: l10n.restart,
                icon: Icons.refresh_rounded,
                onPressed: restart,
              ),
              if (settings.hintsEnabled &&
                  playing &&
                  _session.unplacedInRound.isNotEmpty)
                StageButton(
                  tooltip: l10n.hintAction,
                  icon: Icons.lightbulb_outline_rounded,
                  onPressed: showHint,
                ),
            ],
      footer: promo || !playing
          ? const []
          : [
              RoundHearts(
                filled: roundFilled,
                total: roundItems.length,
                motion: motion,
              ),
            ],
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Size the pictures from the board itself: every slot in one row
          // where the board is wide enough, and as large as the height allows
          // once the tray of pieces has taken its share underneath.
          final count = math.max(roundItems.length, 1);
          final labelBottom = presentation != MatchPresentation.listen;
          // Size from the full round so art does not jump as pieces are placed.
          final slotArt = MatchArtLayout.boardArtSize(
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            slotCount: count,
            pieceCount: count,
            labelOnPieces: labelBottom,
            scale: scale,
            promo: promo,
          );
          final pieceArt = slotArt;
          final gap = MatchArtLayout.gap;
          const rowGap = MatchArtLayout.rowGap;
          final topSlots = Wrap(
            spacing: gap,
            runSpacing: gap,
            alignment: WrapAlignment.center,
            children: [
              for (final item in roundItems)
                DropSlot(
                  item: item,
                  filled: _session.placedIds.contains(item.id),
                  hinted:
                      settings.hintsEnabled && _hintTargetId == item.id,
                  glowing:
                      !_session.placedIds.contains(item.id) &&
                      _selectedId == item.id,
                  scale: scale,
                  artSize: slotArt,
                  motion: motion,
                  showLabel: false,
                  silhouette: silhouette,
                  shakeTick: _shakeSlotId == item.id ? _shakeTick : 0,
                  placeTick: _lastPlacedId == item.id ? _placeTick : 0,
                  onAccept: _onDrop,
                  onTap: () => _onTargetTap(item.id),
                ),
            ],
          );

          final bottomPieces = Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (index, item)
                  in _session.unplacedInRound.indexed) ...[
                if (index > 0) SizedBox(width: gap),
                DraggablePiece(
                  item: item,
                  label: localizeItem(l10n, item.id),
                  selected: _selectedId == item.id,
                  motion: motion,
                  artSize: pieceArt,
                  showLabel: labelBottom,
                  onTap: () => _onItemTap(item),
                ),
              ],
            ],
          );

          if (!playing) {
            return Center(child: topSlots);
          }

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
