import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/l10n/catalog_copy.dart';
import '../../../core/l10n/product_copy.dart';
import '../../../shared/models/difficulty_level.dart';
import '../engine/game_config.dart';
import '../engine/game_playbook.dart';
import '../engine/game_state.dart';
import '../engine/gameplay_bundle.dart';
import 'gameplay_widgets.dart';

/// Pick-the-match style (matching, shadows, tap selection).
class TapPickGame extends StatefulWidget {
  const TapPickGame({
    super.key,
    required this.config,
    required this.bundle,
    required this.rules,
    required this.onCompleted,
    this.silhouetteTarget = false,
    this.promptTemplate,
  });

  final GameConfig config;
  final GameplayBundle bundle;
  final GamePlayRules rules;
  final VoidCallback onCompleted;
  final bool silhouetteTarget;
  final String? promptTemplate;

  @override
  State<TapPickGame> createState() => _TapPickGameState();
}

class _TapPickGameState extends State<TapPickGame> {
  late final Random _random;
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;
  late GameplayItem _target;
  late List<GameplayItem> _options;

  @override
  void initState() {
    super.initState();
    _random = Random(widget.config.definition.id.hashCode);
    _newRound();
  }

  void _newRound() {
    final pool = widget.bundle.uniqueItems();
  final target = pool[_random.nextInt(pool.length)];
    final count = widget.config.difficulty.optionCount;
    setState(() {
      _target = target;
      _options = widget.bundle.optionsForTarget(target, count, random: _random);
      _feedback = GameFeedbackKind.neutral;
    });
  }

  void _pick(GameplayItem choice) {
    final ok = choice.id == _target.id;
    setState(() {
      _feedback = ok ? GameFeedbackKind.correct : GameFeedbackKind.tryAgain;
      if (ok) {
        _round++;
        if (_round >= roundsToWin) {
          widget.onCompleted();
        } else {
          Future<void>.delayed(const Duration(milliseconds: 500), () {
            if (mounted) _newRound();
          });
        }
      }
    });
  }

  String _prompt(BuildContext context) {
    final tr = Localizations.localeOf(context).languageCode == 'tr';
    if (widget.promptTemplate != null) {
      return widget.promptTemplate!.replaceAll(
        '{name}',
        ProductCopy.name(context, _target.id),
      );
    }
    return tr ? widget.rules.promptTr : widget.rules.promptEn;
  }

  @override
  Widget build(BuildContext context) {
    final cross = _options.length <= 2 ? 2 : (_options.length <= 4 ? 2 : 3);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GameTitleHeader(
          title: CatalogCopy.game(context, widget.config.definition.id),
        ),
        const SizedBox(height: 8),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(text: _prompt(context)),
        SizedBox(
          height: 130,
          child: ItemImageTile(
            assetPath: _target.assetPath,
            productId: _target.id,
            silhouette: widget.silhouetteTarget,
            showLabel: !widget.silhouetteTarget,
            height: 130,
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: cross,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.85,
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

/// Sort items into two labeled buckets.
class SortingGame extends StatefulWidget {
  const SortingGame({
    super.key,
    required this.config,
    required this.bundle,
    required this.rules,
    required this.onCompleted,
  });

  final GameConfig config;
  final GameplayBundle bundle;
  final GamePlayRules rules;
  final VoidCallback onCompleted;

  @override
  State<SortingGame> createState() => _SortingGameState();
}

class _SortingGameState extends State<SortingGame> {
  late final (List<GameplayItem> left, List<GameplayItem> right) _buckets;
  late List<GameplayItem> _remaining;
  final Set<String> _leftIds = {};
  final Set<String> _rightIds = {};
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;

  @override
  void initState() {
    super.initState();
    _buckets = widget.bundle.sortingBuckets();
    for (final i in _buckets.$1) {
      _leftIds.add(i.id);
    }
    for (final i in _buckets.$2) {
      _rightIds.add(i.id);
    }
    _remaining = [...widget.bundle.uniqueItems()]..shuffle();
    if (_remaining.length > 4) {
      _remaining = _remaining.sublist(0, 4);
    }
  }

  void _place(GameplayItem item, bool leftBucket) {
    final correct =
        leftBucket ? _leftIds.contains(item.id) : _rightIds.contains(item.id);
    setState(() {
      _feedback =
          correct ? GameFeedbackKind.correct : GameFeedbackKind.tryAgain;
      if (correct) {
        _remaining.removeWhere((e) => e.id == item.id);
        if (_remaining.isEmpty) {
          _round++;
          if (_round >= roundsToWin) {
            widget.onCompleted();
          } else {
            _remaining = [...widget.bundle.uniqueItems()]..shuffle();
            if (_remaining.length > 4) {
              _remaining = _remaining.sublist(0, 4);
            }
            _feedback = GameFeedbackKind.neutral;
          }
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
          title: CatalogCopy.game(context, widget.config.definition.id),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(
          text: Localizations.localeOf(context).languageCode == 'tr'
              ? widget.rules.promptTr
              : widget.rules.promptEn,
        ),
        Row(
          children: [
            Expanded(child: _Bucket(label: 'Group A', isLeft: true)),
            const SizedBox(width: 8),
            Expanded(child: _Bucket(label: 'Group B', isLeft: false)),
          ],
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
                    width: 140,
                    child: _DraggableItem(item: item),
                  ),
                )
                .toList(),
          ),
        ),
        FeedbackBanner(feedback: _feedback),
      ],
    );
  }
}

class _Bucket extends StatelessWidget {
  const _Bucket({required this.label, required this.isLeft});

  final String label;
  final bool isLeft;

  @override
  Widget build(BuildContext context) {
    return DragTarget<GameplayItem>(
      onAcceptWithDetails: (d) {
        final state = context.findAncestorStateOfType<_SortingGameState>();
        state?._place(d.data, isLeft);
      },
      builder: (context, candidates, _) {
        return Container(
          height: 100,
          decoration: BoxDecoration(
            color: MimiColorsBucket.tint(isLeft, candidates.isNotEmpty),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: candidates.isNotEmpty
                  ? const Color(0xFF83C9BB)
                  : const Color(0x3383C9BB),
              width: 2,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
        );
      },
    );
  }
}

abstract final class MimiColorsBucket {
  static Color tint(bool left, bool hover) {
    if (hover) return const Color(0x5583C9BB);
    return left ? const Color(0x22A9B8F5) : const Color(0x22FFD58C);
  }
}

class _DraggableItem extends StatelessWidget {
  const _DraggableItem({required this.item});

  final GameplayItem item;

  @override
  Widget build(BuildContext context) {
    return Draggable<GameplayItem>(
      data: item,
      feedback: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: 100,
          height: 100,
          child: ItemImageTile(
            assetPath: item.assetPath,
            productId: item.id,
            height: 70,
            showLabel: false,
          ),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.35,
        child: ItemImageTile(
          assetPath: item.assetPath,
          productId: item.id,
          height: 90,
        ),
      ),
      child: ItemImageTile(
        assetPath: item.assetPath,
        productId: item.id,
        height: 90,
      ),
    );
  }
}

/// Tap items in the correct order.
class SequencingGame extends StatefulWidget {
  const SequencingGame({
    super.key,
    required this.config,
    required this.bundle,
    required this.rules,
    required this.onCompleted,
  });

  final GameConfig config;
  final GameplayBundle bundle;
  final GamePlayRules rules;
  final VoidCallback onCompleted;

  @override
  State<SequencingGame> createState() => _SequencingGameState();
}

class _SequencingGameState extends State<SequencingGame> {
  late List<GameplayItem> _sequence;
  late List<GameplayItem> _pool;
  int _step = 0;
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;

  @override
  void initState() {
    super.initState();
    _startRound();
  }

  void _startRound() {
    final pool = widget.rules.preserveItemOrder
        ? widget.bundle.playOrderItems()
        : widget.bundle.uniqueItems();
    final len = min(3, pool.length);
    _sequence = pool.sublist(0, len);
    _pool = [..._sequence]..shuffle();
    _step = 0;
    _feedback = GameFeedbackKind.neutral;
  }

  void _tap(GameplayItem item) {
    final expected = _sequence[_step];
    if (item.id != expected.id) {
      setState(() => _feedback = GameFeedbackKind.tryAgain);
      return;
    }
    setState(() {
      _feedback = GameFeedbackKind.correct;
      _pool.removeWhere((e) => e.id == item.id);
      _step++;
      if (_step >= _sequence.length) {
        _round++;
        if (_round >= roundsToWin) {
          widget.onCompleted();
        } else {
          Future<void>.delayed(const Duration(milliseconds: 400), () {
            if (mounted) {
              setState(_startRound);
            }
          });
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
          title: CatalogCopy.game(context, widget.config.definition.id),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(
          text: Localizations.localeOf(context).languageCode == 'tr'
              ? widget.rules.promptTr
              : widget.rules.promptEn,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_sequence.length, (i) {
            final done = i < _step;
            return Padding(
              padding: const EdgeInsets.all(4),
              child: CircleAvatar(
                radius: 14,
                backgroundColor:
                    done ? const Color(0xFF83C9BB) : const Color(0x3383C9BB),
                child: Text('${i + 1}', style: const TextStyle(fontSize: 12)),
              ),
            );
          }),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.85,
            ),
            itemCount: _pool.length,
            itemBuilder: (context, index) {
              final item = _pool[index];
              return ItemImageTile(
                assetPath: item.assetPath,
                productId: item.id,
                height: 80,
                onTap: () => _tap(item),
              );
            },
          ),
        ),
        FeedbackBanner(feedback: _feedback),
      ],
    );
  }
}

/// Place pieces into numbered slots (puzzle).
class PuzzleGame extends StatefulWidget {
  const PuzzleGame({
    super.key,
    required this.config,
    required this.bundle,
    required this.rules,
    required this.onCompleted,
  });

  final GameConfig config;
  final GameplayBundle bundle;
  final GamePlayRules rules;
  final VoidCallback onCompleted;

  @override
  State<PuzzleGame> createState() => _PuzzleGameState();
}

class _PuzzleGameState extends State<PuzzleGame> {
  late List<GameplayItem> _pieces;
  final List<GameplayItem?> _slots = [null, null, null];
  GameplayItem? _selected;
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;

  @override
  late List<GameplayItem> _order;

  @override
  void initState() {
    super.initState();
    _order = widget.bundle.playOrderItems();
    if (_order.length > 3) _order = _order.sublist(0, 3);
    _pieces = [..._order]..shuffle();
  }

  void _selectPiece(GameplayItem item) {
    setState(() => _selected = item);
  }

  void _placeSlot(int index) {
    if (_selected == null) return;
    final expected = _order[index];
    if (_selected!.id != expected.id) {
      setState(() => _feedback = GameFeedbackKind.tryAgain);
      return;
    }
    setState(() {
      _slots[index] = _selected;
      _pieces.removeWhere((e) => e.id == _selected!.id);
      _selected = null;
      _feedback = GameFeedbackKind.correct;
      if (_slots.every((s) => s != null)) {
        _round++;
        if (_round >= roundsToWin) {
          widget.onCompleted();
        } else {
          for (var i = 0; i < _slots.length; i++) {
            _slots[i] = null;
          }
          _pieces = [..._order]..shuffle();
          _feedback = GameFeedbackKind.neutral;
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
          title: CatalogCopy.game(context, widget.config.definition.id),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(
          text: Localizations.localeOf(context).languageCode == 'tr'
              ? widget.rules.promptTr
              : widget.rules.promptEn,
        ),
        Row(
          children: List.generate(3, (i) {
            final placed = _slots[i];
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: InkWell(
                  onTap: () => _placeSlot(i),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    height: 110,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0x5583C9BB)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: placed != null
                        ? ItemImageTile(
                            assetPath: placed.assetPath,
                            productId: placed.id,
                            height: 90,
                            showLabel: false,
                          )
                        : Center(
                            child: Text(
                              '${i + 1}',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                          ),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: _pieces
                .map(
                  (p) => SizedBox(
                    width: 120,
                    child: ItemImageTile(
                      assetPath: p.assetPath,
                      productId: p.id,
                      height: 90,
                      selected: _selected?.id == p.id,
                      onTap: () => _selectPiece(p),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        FeedbackBanner(feedback: _feedback),
      ],
    );
  }
}

class CountingGame extends StatefulWidget {
  const CountingGame({
    super.key,
    required this.config,
    required this.bundle,
    required this.rules,
    required this.onCompleted,
  });

  final GameConfig config;
  final GameplayBundle bundle;
  final GamePlayRules rules;
  final VoidCallback onCompleted;

  @override
  State<CountingGame> createState() => _CountingGameState();
}

class _CountingGameState extends State<CountingGame> {
  late final Random _random;
  late GameplayItem _item;
  late int _count;
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;

  @override
  void initState() {
    super.initState();
    _random = Random(widget.config.definition.id.hashCode);
    _newRound();
  }

  void _newRound() {
    final pool = widget.bundle.uniqueItems();
    _item = pool[_random.nextInt(pool.length)];
    _count = 1 + _random.nextInt(min(4, pool.length));
    _feedback = GameFeedbackKind.neutral;
  }

  void _pick(int n) {
    final ok = n == _count;
    setState(() {
      _feedback = ok ? GameFeedbackKind.correct : GameFeedbackKind.tryAgain;
      if (ok) {
        _round++;
        if (_round >= roundsToWin) {
          widget.onCompleted();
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GameTitleHeader(
          title: CatalogCopy.game(context, widget.config.definition.id),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(
          text: Localizations.localeOf(context).languageCode == 'tr'
              ? widget.rules.promptTr
              : widget.rules.promptEn,
        ),
        SizedBox(
          height: 100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _count,
              (_) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: SizedBox(
                  width: 72,
                  child: ItemImageTile(
                    assetPath: _item.assetPath,
                    productId: _item.id,
                    height: 72,
                    showLabel: false,
                  ),
                ),
              ),
            ),
          ),
        ),
        const Spacer(),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          children: List.generate(4, (i) {
            final n = i + 1;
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
}

class SimulationGame extends StatefulWidget {
  const SimulationGame({
    super.key,
    required this.config,
    required this.bundle,
    required this.rules,
    required this.onCompleted,
  });

  final GameConfig config;
  final GameplayBundle bundle;
  final GamePlayRules rules;
  final VoidCallback onCompleted;

  @override
  State<SimulationGame> createState() => _SimulationGameState();
}

class _SimulationGameState extends State<SimulationGame> {
  late final Random _random;
  late List<GameplayItem> _steps;
  late List<GameplayItem> _options;
  int _index = 0;
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;

  @override
  void initState() {
    super.initState();
    _random = Random(widget.config.definition.id.hashCode);
    final pool = widget.rules.preserveItemOrder
        ? widget.bundle.playOrderItems()
        : widget.bundle.uniqueItems();
    _steps = pool.sublist(0, min(3, pool.length));
    _options = widget.bundle.optionsForTarget(
      _steps[_index],
      widget.config.difficulty.optionCount,
      random: _random,
    );
  }

  void _tap(GameplayItem item) {
    if (item.id != _steps[_index].id) {
      setState(() => _feedback = GameFeedbackKind.tryAgain);
      return;
    }
    setState(() {
      _feedback = GameFeedbackKind.correct;
      _index++;
      if (_index >= _steps.length) {
        _round++;
        if (_round >= roundsToWin) {
          widget.onCompleted();
        } else {
          _index = 0;
          _feedback = GameFeedbackKind.neutral;
        }
      } else {
        _options = widget.bundle.optionsForTarget(
          _steps[_index],
          widget.config.difficulty.optionCount,
          random: _random,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final step = _steps[_index];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GameTitleHeader(
          title: CatalogCopy.game(context, widget.config.definition.id),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(
          text: Localizations.localeOf(context).languageCode == 'tr'
              ? '${widget.rules.promptTr} (${_index + 1}/${_steps.length}: ${ProductCopy.name(context, step.id)})'
              : '${widget.rules.promptEn} (step ${_index + 1}/${_steps.length}: ${ProductCopy.name(context, step.id)})',
        ),
        SizedBox(
          height: 140,
          child: ItemImageTile(
            assetPath: widget.bundle.heroPath,
            productId: widget.bundle.items.first.id,
            height: 140,
            showLabel: false,
          ),
        ),
        const SizedBox(height: 12),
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
                onTap: () => _tap(item),
              );
            },
          ),
        ),
        FeedbackBanner(feedback: _feedback),
      ],
    );
  }
}

class CommunicationGame extends StatefulWidget {
  const CommunicationGame({
    super.key,
    required this.config,
    required this.bundle,
    required this.rules,
    required this.onCompleted,
  });

  final GameConfig config;
  final GameplayBundle bundle;
  final GamePlayRules rules;
  final VoidCallback onCompleted;

  @override
  State<CommunicationGame> createState() => _CommunicationGameState();
}

class _CommunicationGameState extends State<CommunicationGame> {
  late final Random _random;
  int _round = 0;
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;
  late GameplayItem _answer;
  late List<GameplayItem> _choices;

  @override
  void initState() {
    super.initState();
    _random = Random(widget.config.definition.id.hashCode);
    _newRound();
  }

  void _newRound() {
    final pool = widget.bundle.uniqueItems();
    final keyword = GamePlayRules.communicationAnswerKeyword(
      widget.config.definition.id,
    );
    if (keyword != null) {
      _answer = pool.firstWhere(
        (i) => i.id.toLowerCase().contains(keyword),
        orElse: () => pool.first,
      );
    } else {
      _answer = pool[_random.nextInt(pool.length)];
    }
    _choices = widget.bundle.optionsForTarget(
      _answer,
      widget.config.difficulty.optionCount,
      random: _random,
    );
    _feedback = GameFeedbackKind.neutral;
  }

  void _pick(GameplayItem item) {
    final ok = item.id == _answer.id;
    setState(() {
      _feedback = ok ? GameFeedbackKind.correct : GameFeedbackKind.tryAgain;
      if (ok) {
        _round++;
        if (_round >= roundsToWin) {
          widget.onCompleted();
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GameTitleHeader(
          title: CatalogCopy.game(context, widget.config.definition.id),
        ),
        RoundDots(round: _round, total: roundsToWin),
        PromptLine(
          text: Localizations.localeOf(context).languageCode == 'tr'
              ? widget.rules.promptTr
              : widget.rules.promptEn,
        ),
        SizedBox(
          height: 120,
          child: ItemImageTile(
            assetPath: widget.bundle.heroPath,
            productId: widget.bundle.items.first.id,
            height: 120,
            showLabel: false,
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.separated(
            itemCount: _choices.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final item = _choices[index];
              return ItemImageTile(
                assetPath: item.assetPath,
                productId: item.id,
                height: 72,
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