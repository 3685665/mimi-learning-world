import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/l10n/catalog_copy.dart';
import '../../../shared/models/difficulty_level.dart';
import '../engine/game_session_context.dart';
import '../engine/game_state.dart';
import '../engine/gameplay_bundle.dart';
import 'gameplay_widgets.dart';

/// Scene on top (cue), tap the matching answer below (pairs in item list).
class ScenePickGame extends StatefulWidget {
  const ScenePickGame({super.key, required this.session});

  final GameSessionContext session;

  @override
  State<ScenePickGame> createState() => _ScenePickGameState();
}

class _ScenePickGameState extends State<ScenePickGame> {
  late final Random _random;
  int _round = 0;
  int _pairStart = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;
  late GameplayItem _scene;
  late GameplayItem _answer;
  late List<GameplayItem> _options;

  @override
  void initState() {
    super.initState();
    _random = Random(widget.session.gameId.hashCode);
    _newRound();
  }

  void _newRound() {
    final items = widget.session.bundle.items;
    if (items.length >= 2) {
      _pairStart = (_pairStart + 2) % max(2, items.length - (items.length % 2));
      if (_pairStart + 1 >= items.length) _pairStart = 0;
      _scene = items[_pairStart];
      _answer = items[_pairStart + 1];
    } else {
      _scene = items.first;
      _answer = items.first;
    }
    _options = widget.session.bundle.optionsForTarget(
      _answer,
      widget.session.config.difficulty.optionCount,
      random: _random,
    );
    _feedback = GameFeedbackKind.neutral;
  }

  void _pick(GameplayItem choice) {
    final ok = choice.id == _answer.id;
    setState(() {
      _feedback = ok ? GameFeedbackKind.correct : GameFeedbackKind.tryAgain;
      if (ok) {
        _round++;
        if (_round >= roundsToWin) {
          widget.session.onCompleted();
        } else {
          Future<void>.delayed(const Duration(milliseconds: 450), () {
            if (mounted) setState(_newRound);
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tr = Localizations.localeOf(context).languageCode == 'tr';
    final cross = _options.length <= 2 ? 2 : 2;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GameTitleHeader(
          title: CatalogCopy.game(context, widget.session.gameId),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(
          text: tr
              ? widget.session.rules.promptTr
              : widget.session.rules.promptEn,
        ),
        SizedBox(
          height: 140,
          child: ItemImageTile(
            assetPath: _scene.assetPath,
            productId: _scene.id,
            height: 140,
            showLabel: true,
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: cross,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.9,
            ),
            itemCount: _options.length,
            itemBuilder: (context, index) {
              final item = _options[index];
              return ItemImageTile(
                assetPath: item.assetPath,
                productId: item.id,
                height: 90,
                onTap: () => _pick(item),
              );
            },
          ),
        ),
        FeedbackBanner(feedback: _feedback),
      ],
    );
  }
}

/// Wanted item on a card; find it among choices (find product / object / letter).
class FindOnShelfGame extends StatefulWidget {
  const FindOnShelfGame({super.key, required this.session});

  final GameSessionContext session;

  @override
  State<FindOnShelfGame> createState() => _FindOnShelfGameState();
}

class _FindOnShelfGameState extends State<FindOnShelfGame> {
  late final Random _random;
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;
  late GameplayItem _target;
  late List<GameplayItem> _options;

  @override
  void initState() {
    super.initState();
    _random = Random(widget.session.gameId.hashCode);
    _newRound();
  }

  void _newRound() {
    final pool = widget.session.bundle.playOrderItems();
    _target = pool[_random.nextInt(pool.length)];
    _options = widget.session.bundle.optionsForTarget(
      _target,
      widget.session.config.difficulty.optionCount,
      random: _random,
    );
    _feedback = GameFeedbackKind.neutral;
  }

  void _pick(GameplayItem choice) {
    final ok = choice.id == _target.id;
    setState(() {
      _feedback = ok ? GameFeedbackKind.correct : GameFeedbackKind.tryAgain;
      if (ok) {
        _round++;
        if (_round >= roundsToWin) {
          widget.session.onCompleted();
        } else {
          Future<void>.delayed(const Duration(milliseconds: 450), () {
            if (mounted) setState(_newRound);
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tr = Localizations.localeOf(context).languageCode == 'tr';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GameTitleHeader(
          title: CatalogCopy.game(context, widget.session.gameId),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(
          text: tr
              ? widget.session.rules.promptTr
              : widget.session.rules.promptEn,
        ),
        Text(
          tr ? 'İstenen:' : 'Wanted:',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelLarge,
        ),
        SizedBox(
          height: 130,
          child: ItemImageTile(
            assetPath: _target.assetPath,
            productId: _target.id,
            height: 130,
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.9,
            ),
            itemCount: _options.length,
            itemBuilder: (context, index) {
              final item = _options[index];
              return ItemImageTile(
                assetPath: item.assetPath,
                productId: item.id,
                height: 90,
                onTap: () => _pick(item),
              );
            },
          ),
        ),
        FeedbackBanner(feedback: _feedback),
      ],
    );
  }
}

class FirstLetterGame extends StatefulWidget {
  const FirstLetterGame({super.key, required this.session});

  final GameSessionContext session;

  @override
  State<FirstLetterGame> createState() => _FirstLetterGameState();
}

class _FirstLetterGameState extends State<FirstLetterGame> {
  late final Random _random;
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;
  late GameplayItem _word;
  late GameplayItem _letter;
  late List<GameplayItem> _options;

  List<GameplayItem> get _letters => widget.session.bundle.items
      .where((i) => RegExp(r'^letter[A-Z]$', caseSensitive: false).hasMatch(i.id))
      .toList();

  List<GameplayItem> get _words => widget.session.bundle.items
      .where(
        (i) => !RegExp(r'^letter[A-Z]$', caseSensitive: false).hasMatch(i.id),
      )
      .toList();

  @override
  void initState() {
    super.initState();
    _random = Random(widget.session.gameId.hashCode);
    _newRound();
  }

  void _newRound() {
    final words = _words.isNotEmpty ? _words : widget.session.bundle.items;
    final letters = _letters.isNotEmpty ? _letters : widget.session.bundle.items;
    _word = words[_random.nextInt(words.length)];
    final guess = 'letter${_word.id.isNotEmpty ? _word.id[0].toUpperCase() : 'A'}';
    _letter = letters.firstWhere(
      (l) => l.id.toLowerCase() == guess.toLowerCase(),
      orElse: () => letters[_random.nextInt(letters.length)],
    );
    _options = widget.session.bundle.optionsForTarget(
      _letter,
      widget.session.config.difficulty.optionCount,
      random: _random,
    );
    _feedback = GameFeedbackKind.neutral;
  }

  void _pick(GameplayItem choice) {
    final ok = choice.id == _letter.id;
    setState(() {
      _feedback = ok ? GameFeedbackKind.correct : GameFeedbackKind.tryAgain;
      if (ok) {
        _round++;
        if (_round >= roundsToWin) {
          widget.session.onCompleted();
        } else {
          _newRound();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tr = Localizations.localeOf(context).languageCode == 'tr';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GameTitleHeader(
          title: CatalogCopy.game(context, widget.session.gameId),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(
          text: tr
              ? widget.session.rules.promptTr
              : widget.session.rules.promptEn,
        ),
        SizedBox(
          height: 120,
          child: ItemImageTile(
            assetPath: _word.assetPath,
            productId: _word.id,
            height: 120,
          ),
        ),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: _options.length,
            itemBuilder: (context, i) {
              final item = _options[i];
              return ItemImageTile(
                assetPath: item.assetPath,
                productId: item.id,
                height: 90,
                onTap: () => _pick(item),
              );
            },
          ),
        ),
        FeedbackBanner(feedback: _feedback),
      ],
    );
  }
}

class LetterSoundGame extends StatefulWidget {
  const LetterSoundGame({super.key, required this.session});

  final GameSessionContext session;

  @override
  State<LetterSoundGame> createState() => _LetterSoundGameState();
}

class _LetterSoundGameState extends State<LetterSoundGame> {
  late final Random _random;
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;
  late GameplayItem _letter;
  late GameplayItem _answer;
  late List<GameplayItem> _options;

  List<GameplayItem> get _letters => widget.session.bundle.items
      .where((i) => i.id.toLowerCase().startsWith('letter'))
      .toList();

  List<GameplayItem> get _pictures => widget.session.bundle.items
      .where((i) => !i.id.toLowerCase().startsWith('letter'))
      .toList();

  @override
  void initState() {
    super.initState();
    _random = Random(widget.session.gameId.hashCode);
    _newRound();
  }

  void _newRound() {
    final letters = _letters.isNotEmpty ? _letters : widget.session.bundle.items;
    final pics = _pictures.isNotEmpty ? _pictures : widget.session.bundle.items;
    _letter = letters[_random.nextInt(letters.length)];
    final ch = _letter.id.replaceAll(RegExp(r'letter', caseSensitive: false), '');
    final want = ch.isNotEmpty ? ch[0].toLowerCase() : 'a';
    _answer = pics.firstWhere(
      (p) => p.id.toLowerCase().startsWith(want),
      orElse: () => pics[_random.nextInt(pics.length)],
    );
    _options = widget.session.bundle.optionsForTarget(
      _answer,
      widget.session.config.difficulty.optionCount,
      random: _random,
    );
    _feedback = GameFeedbackKind.neutral;
  }

  void _pick(GameplayItem choice) {
    final ok = choice.id == _answer.id;
    setState(() {
      _feedback = ok ? GameFeedbackKind.correct : GameFeedbackKind.tryAgain;
      if (ok) {
        _round++;
        if (_round >= roundsToWin) {
          widget.session.onCompleted();
        } else {
          _newRound();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tr = Localizations.localeOf(context).languageCode == 'tr';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GameTitleHeader(
          title: CatalogCopy.game(context, widget.session.gameId),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(
          text: tr
              ? widget.session.rules.promptTr
              : widget.session.rules.promptEn,
        ),
        SizedBox(
          height: 120,
          child: ItemImageTile(
            assetPath: _letter.assetPath,
            productId: _letter.id,
            height: 120,
          ),
        ),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: _options.length,
            itemBuilder: (context, i) {
              final item = _options[i];
              return ItemImageTile(
                assetPath: item.assetPath,
                productId: item.id,
                height: 90,
                onTap: () => _pick(item),
              );
            },
          ),
        ),
        FeedbackBanner(feedback: _feedback),
      ],
    );
  }
}