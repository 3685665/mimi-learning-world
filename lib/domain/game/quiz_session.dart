import 'dart:math';

import 'group_photo_roster.dart';
import '../models/game_item.dart';
import '../models/signature_game_mode.dart';

class QuizQuestion {
  const QuizQuestion({
    required this.promptKey,
    required this.correctId,
    required this.options,
    required this.listen,
  });

  final String promptKey;
  final String correctId;
  final List<GameItem> options;
  final bool listen;
}

class QuizSession {
  const QuizSession({
    required this.questions,
    required this.index,
    required this.correctIds,
  });

  factory QuizSession.start({
    required List<GameItem> items,
    int questionCount = 15,
    Random? random,
  }) {
    if (items.length < 2) {
      throw ArgumentError('A quiz needs at least two items.');
    }
    final rng = random ?? Random();
    final pool = List<GameItem>.from(items);
    final order = List<GameItem>.from(pool)..shuffle(rng);
    final questions = <QuizQuestion>[];

    for (var i = 0; i < questionCount; i++) {
      final correct = order[i % order.length];
      questions.add(
        _build(
          pool,
          correct,
          'tapWhatYouHear',
          rng,
          listen: true,
        ),
      );
    }

    return QuizSession(
      questions: List<QuizQuestion>.unmodifiable(questions),
      index: 0,
      correctIds: const {},
    );
  }

  factory QuizSession.startForSignature({
    required List<GameItem> items,
    required SignatureGameModeId mode,
    String? categoryId,
    int questionCount = 15,
    Random? random,
  }) {
    if (items.length < 2) {
      throw ArgumentError('A quiz needs at least two items.');
    }
    final rng = random ?? Random();
    final pool = switch (mode) {
      SignatureGameModeId.groupPhoto when categoryId != null =>
        GroupPhotoRoster.castForCategory(categoryId),
      SignatureGameModeId.groupPhoto => GroupPhotoRoster.visibleItems(items),
      _ => List<GameItem>.from(items),
    };
    if (pool.length < 2) {
      throw ArgumentError('Group photo needs at least two visible characters.');
    }
    final order = List<GameItem>.from(pool)..shuffle(rng);
    final promptKey = switch (mode) {
      SignatureGameModeId.pictureWord => 'signaturePictureWord',
      SignatureGameModeId.groupPhoto => 'signatureGroupPhoto',
      SignatureGameModeId.wordSticker => 'signatureWordSticker',
    };
    final listen = switch (mode) {
      SignatureGameModeId.pictureWord => false,
      SignatureGameModeId.groupPhoto => true,
      SignatureGameModeId.wordSticker => false,
    };
    final questions = <QuizQuestion>[];

    for (var i = 0; i < questionCount; i++) {
      final correct = order[i % order.length];
      questions.add(
        _build(pool, correct, promptKey, rng, listen: listen),
      );
    }

    return QuizSession(
      questions: List<QuizQuestion>.unmodifiable(questions),
      index: 0,
      correctIds: const {},
    );
  }

  final List<QuizQuestion> questions;
  final int index;
  final Set<String> correctIds;

  QuizQuestion get current => questions[index];

  bool get isComplete => index >= questions.length;

  int get totalCount => questions.length;

  int get placedCount => correctIds.length;

  bool answer(String itemId) => itemId == current.correctId;

  QuizSession markCorrect() {
    return QuizSession(
      questions: questions,
      index: index,
      correctIds: {...correctIds, current.correctId},
    );
  }

  QuizSession advance() {
    if (isComplete) {
      return this;
    }
    return QuizSession(
      questions: questions,
      index: index + 1,
      correctIds: correctIds,
    );
  }

  static QuizQuestion _build(
    List<GameItem> pool,
    GameItem correct,
    String promptKey,
    Random rng, {
    required bool listen,
  }) {
    final others = pool.where((item) => item.id != correct.id).toList()
      ..shuffle(rng);
    final options = [correct, ...others.take(2)]..shuffle(rng);
    return QuizQuestion(
      promptKey: promptKey,
      correctId: correct.id,
      options: List<GameItem>.unmodifiable(options),
      listen: listen,
    );
  }
}
