import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/l10n/catalog_copy.dart';
import '../../../shared/models/difficulty_level.dart';
import '../engine/game_session_context.dart';
import '../engine/game_state.dart';
import '../engine/game_playbook.dart';
import '../engine/sort_buckets.dart';
import '../engine/gameplay_bundle.dart';
import '../engine/sort_buckets.dart';
import 'gameplay_widgets.dart';

/// Flip-two-cards memory (sock match and similar).
class MemoryPairsGame extends StatefulWidget {
  const MemoryPairsGame({super.key, required this.session});

  final GameSessionContext session;

  @override
  State<MemoryPairsGame> createState() => _MemoryPairsGameState();
}

class _MemoryPairsGameState extends State<MemoryPairsGame> {
  late final List<_MemCard> _cards;
  int? _firstIx;
  int _matches = 0;
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;
  bool _lock = false;

  @override
  void initState() {
    super.initState();
    _deal();
  }

  void _deal() {
    final items = widget.session.bundle.uniqueItems().take(3).toList();
    final pairs = <GameplayItem>[];
    for (final i in items) {
      pairs.add(i);
      pairs.add(i);
    }
    pairs.shuffle();
    _cards = pairs
        .map((i) => _MemCard(item: i, faceUp: false, matched: false))
        .toList();
    _firstIx = null;
    _matches = 0;
    _feedback = GameFeedbackKind.neutral;
    _lock = false;
  }

  Future<void> _tap(int index) async {
    if (_lock || _cards[index].matched || _cards[index].faceUp) return;
    setState(() => _cards[index].faceUp = true);
    if (_firstIx == null) {
      setState(() => _firstIx = index);
      return;
    }
    final a = _cards[_firstIx!];
    final b = _cards[index];
    if (a.item.id == b.item.id) {
      setState(() {
        a.matched = true;
        b.matched = true;
        _matches++;
        _firstIx = null;
        _feedback = GameFeedbackKind.correct;
      });
      if (_matches >= 3) {
        _round++;
        if (_round >= roundsToWin) {
          widget.session.onCompleted();
        } else {
          await Future<void>.delayed(const Duration(milliseconds: 500));
          if (mounted) setState(_deal);
        }
      }
    } else {
      _lock = true;
      setState(() => _feedback = GameFeedbackKind.tryAgain);
      await Future<void>.delayed(const Duration(milliseconds: 700));
      if (!mounted) return;
      setState(() {
        a.faceUp = false;
        b.faceUp = false;
        _firstIx = null;
        _lock = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GameTitleHeader(
          title: CatalogCopy.game(context, widget.session.gameId),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(text: _localizedPrompt(context)),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 0.75,
            ),
            itemCount: _cards.length,
            itemBuilder: (context, index) {
              final card = _cards[index];
              return Material(
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xFFA9B8F5),
                child: InkWell(
                  onTap: () => _tap(index),
                  child: card.faceUp || card.matched
                      ? ItemImageTile(
                          assetPath: card.item.assetPath,
                          productId: card.item.id,
                          height: 90,
                        )
                      : const Center(
                          child: Text('?', style: TextStyle(fontSize: 36)),
                        ),
                ),
              );
            },
          ),
        ),
        FeedbackBanner(feedback: _feedback),
      ],
    );
  }

  String _localizedPrompt(BuildContext context) {
    final tr = Localizations.localeOf(context).languageCode == 'tr';
    return tr
        ? widget.session.rules.promptTr
        : widget.session.rules.promptEn;
  }
}

class _MemCard {
  _MemCard({required this.item, required this.faceUp, required this.matched});

  final GameplayItem item;
  bool faceUp;
  bool matched;
}

class MissingNumberGame extends StatefulWidget {
  const MissingNumberGame({super.key, required this.session});

  final GameSessionContext session;

  @override
  State<MissingNumberGame> createState() => _MissingNumberGameState();
}

class _MissingNumberGameState extends State<MissingNumberGame> {
  late final Random _random;
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;
  late int _missing;
  late List<int> _sequence;

  @override
  void initState() {
    super.initState();
    _random = Random(widget.session.gameId.hashCode);
    _newRound();
  }

  void _newRound() {
    final start = 1 + _random.nextInt(3);
    _sequence = [start, start + 1, start + 2, start + 3];
    _missing = _sequence[_random.nextInt(_sequence.length)];
    _feedback = GameFeedbackKind.neutral;
  }

  void _pick(int n) {
    final ok = n == _missing;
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GameTitleHeader(
          title: CatalogCopy.game(context, widget.session.gameId),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(text: _prompt(context)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _sequence.map((n) {
            final text = n == _missing ? '?' : '$n';
            return Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                radius: 28,
                backgroundColor: const Color(0xFF83C9BB),
                child: Text(text, style: const TextStyle(fontSize: 22)),
              ),
            );
          }).toList(),
        ),
        const Spacer(),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          children: List.generate(4, (i) {
            final n = _sequence.first + i;
            return SizedBox(
              width: 64,
              height: 64,
              child: FilledButton(
                onPressed: () => _pick(n),
                child: Text('$n', style: const TextStyle(fontSize: 22)),
              ),
            );
          }),
        ),
        const Spacer(),
        FeedbackBanner(feedback: _feedback),
      ],
    );
  }

  String _prompt(BuildContext context) {
    final tr = Localizations.localeOf(context).languageCode == 'tr';
    return tr
        ? widget.session.rules.promptTr
        : widget.session.rules.promptEn;
  }
}

class NumberQuantityGame extends StatefulWidget {
  const NumberQuantityGame({super.key, required this.session});

  final GameSessionContext session;

  @override
  State<NumberQuantityGame> createState() => _NumberQuantityGameState();
}

class _NumberQuantityGameState extends State<NumberQuantityGame> {
  late final Random _random;
  late GameplayItem _object;
  late GameplayItem _numeral;
  int _round = 0;
  int _count = 2;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;

  @override
  void initState() {
    super.initState();
    _random = Random(widget.session.gameId.hashCode);
    _newRound();
  }

  void _newRound() {
    final nums = widget.session.bundle.items
        .where((i) => RegExp(r'number\d+').hasMatch(i.id))
        .toList();
    final props = widget.session.bundle.items
        .where((i) => !RegExp(r'number\d+').hasMatch(i.id))
        .toList();
    _numeral = nums.isNotEmpty
        ? nums[_random.nextInt(nums.length)]
        : widget.session.bundle.items.first;
    _object = props.isNotEmpty
        ? props[_random.nextInt(props.length)]
        : widget.session.bundle.items.first;
    final m = RegExp(r'number(\d+)').firstMatch(_numeral.id);
    _count = m != null ? int.parse(m.group(1)!) : 2;
    if (_count < 1) _count = 2;
    if (_count > 4) _count = 4;
    _feedback = GameFeedbackKind.neutral;
  }

  void _pick(GameplayItem choice) {
    final ok = choice.id == _numeral.id;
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
    final options = widget.session.bundle.optionsForTarget(
      _numeral,
      widget.session.config.difficulty.optionCount,
      random: _random,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GameTitleHeader(
          title: CatalogCopy.game(context, widget.session.gameId),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(text: _prompt(context)),
        SizedBox(
          height: 90,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _count,
              (_) => SizedBox(
                width: 70,
                child: ItemImageTile(
                  assetPath: _object.assetPath,
                  productId: _object.id,
                  height: 70,
                  showLabel: false,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: options.length,
            itemBuilder: (context, index) {
              final item = options[index];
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

  String _prompt(BuildContext context) {
    final tr = Localizations.localeOf(context).languageCode == 'tr';
    return tr
        ? widget.session.rules.promptTr
        : widget.session.rules.promptEn;
  }
}

class SimpleAdditionGame extends StatefulWidget {
  const SimpleAdditionGame({super.key, required this.session});

  final GameSessionContext session;

  @override
  State<SimpleAdditionGame> createState() => _SimpleAdditionGameState();
}

class _SimpleAdditionGameState extends State<SimpleAdditionGame> {
  late final Random _random;
  late GameplayItem _item;
  late int _a;
  late int _b;
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;

  @override
  void initState() {
    super.initState();
    _random = Random(widget.session.gameId.hashCode);
    _newRound();
  }

  void _newRound() {
    final pool = widget.session.bundle.uniqueItems();
    _item = pool[_random.nextInt(pool.length)];
    _a = 1 + _random.nextInt(2);
    _b = 1 + _random.nextInt(2);
    _feedback = GameFeedbackKind.neutral;
  }

  void _pick(int n) {
    final ok = n == _a + _b;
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GameTitleHeader(
          title: CatalogCopy.game(context, widget.session.gameId),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(text: _prompt(context)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _pile(_a),
            const Padding(
              padding: EdgeInsets.all(8),
              child: Text('+', style: TextStyle(fontSize: 28)),
            ),
            _pile(_b),
          ],
        ),
        const Spacer(),
        Wrap(
          spacing: 12,
          alignment: WrapAlignment.center,
          children: [2, 3, 4, 5].map((n) {
            return SizedBox(
              width: 64,
              height: 64,
              child: FilledButton(
                onPressed: () => _pick(n),
                child: Text('$n', style: const TextStyle(fontSize: 22)),
              ),
            );
          }).toList(),
        ),
        const Spacer(),
        FeedbackBanner(feedback: _feedback),
      ],
    );
  }

  Widget _pile(int count) => Row(
        children: List.generate(
          count,
          (_) => SizedBox(
            width: 48,
            child: ItemImageTile(
              assetPath: _item.assetPath,
              productId: _item.id,
              height: 48,
              showLabel: false,
            ),
          ),
        ),
      );

  String _prompt(BuildContext context) {
    final tr = Localizations.localeOf(context).languageCode == 'tr';
    return tr
        ? widget.session.rules.promptTr
        : widget.session.rules.promptEn;
  }
}

/// Themed sorting with 2 or 3 buckets.
class ThemedSortingGame extends StatefulWidget {
  const ThemedSortingGame({super.key, required this.session});

  final GameSessionContext session;

  @override
  State<ThemedSortingGame> createState() => _ThemedSortingGameState();
}

class _ThemedSortingGameState extends State<ThemedSortingGame> {
  late List<GameplayItem> _remaining;
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;
  GameplayItem? _selected;

  @override
  void initState() {
    super.initState();
    _remaining = widget.session.bundle.uniqueItems();
    if (_remaining.length > 6) {
      _remaining = _remaining.sublist(0, 6);
    }
  }

  int get _bucketCount => bucketCountFor(widget.session.rules.variant);

  void _placeInBucket(int bucket) {
    final item = _selected;
    if (item == null) return;
    final expected = sortBucketIndex(item, widget.session.rules.variant);
    final ok = bucket == expected;
    setState(() {
      _feedback =
          ok ? GameFeedbackKind.correct : GameFeedbackKind.tryAgain;
      if (ok) {
        _remaining.removeWhere((e) => e.id == item.id);
        _selected = null;
        if (_remaining.isEmpty) {
          _round++;
          if (_round >= roundsToWin) {
            widget.session.onCompleted();
          } else {
            _remaining = widget.session.bundle.uniqueItems();
            if (_remaining.length > 6) {
              _remaining = _remaining.sublist(0, 6);
            }
            _feedback = GameFeedbackKind.neutral;
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tr = Localizations.localeOf(context).languageCode == 'tr';
    final labels = sortBucketLabels(
      widget.session.rules.variant,
      turkish: tr,
    );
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
        Row(
          children: List.generate(_bucketCount, (i) {
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: InkWell(
                  onTap: () => _placeInBucket(i),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    height: 88,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0x5583C9BB)),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(child: Text(labels[i])),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: _remaining
                .map(
                  (item) => SizedBox(
                    width: 120,
                    child: ItemImageTile(
                      assetPath: item.assetPath,
                      productId: item.id,
                      height: 90,
                      selected: _selected?.id == item.id,
                      onTap: () => setState(() => _selected = item),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            tr ? 'Önce resme, sonra gruba dokun' : 'Tap a picture, then a group',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        FeedbackBanner(feedback: _feedback),
      ],
    );
  }
}