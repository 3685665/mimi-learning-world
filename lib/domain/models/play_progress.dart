import '../../features/clothes_catalog/data/clothes_category_ids.dart';

class PlayProgress {
  const PlayProgress({
    this.collectedIds = const {},
    this.exploredCategoryIds = const {},
    this.matchedCategoryIds = const {},
    this.quizCategoryIds = const {},
    this.correctStreak = 0,
    this.lastPlayedCategoryId,
    this.lastPlayedActivity,
  });

  final Set<String> collectedIds;
  final Set<String> exploredCategoryIds;
  final Set<String> matchedCategoryIds;
  final Set<String> quizCategoryIds;
  final int correctStreak;

  /// Aisle and activity the child opened most recently, so the home screen
  /// can offer "play again" without asking them to find it twice.
  final String? lastPlayedCategoryId;
  final String? lastPlayedActivity;

  bool get hasLastPlayed =>
      lastPlayedCategoryId != null && lastPlayedActivity != null;

  int starsFor(String categoryId) {
    var stars = 0;
    if (exploredCategoryIds.contains(categoryId)) {
      stars += 1;
    }
    if (matchedCategoryIds.contains(categoryId)) {
      stars += 1;
    }
    if (quizCategoryIds.contains(categoryId)) {
      stars += 1;
    }
    return stars;
  }

  PlayProgress copyWith({
    Set<String>? collectedIds,
    Set<String>? exploredCategoryIds,
    Set<String>? matchedCategoryIds,
    Set<String>? quizCategoryIds,
    int? correctStreak,
    String? lastPlayedCategoryId,
    String? lastPlayedActivity,
  }) {
    return PlayProgress(
      collectedIds: collectedIds ?? this.collectedIds,
      exploredCategoryIds: exploredCategoryIds ?? this.exploredCategoryIds,
      matchedCategoryIds: matchedCategoryIds ?? this.matchedCategoryIds,
      quizCategoryIds: quizCategoryIds ?? this.quizCategoryIds,
      correctStreak: correctStreak ?? this.correctStreak,
      lastPlayedCategoryId: lastPlayedCategoryId ?? this.lastPlayedCategoryId,
      lastPlayedActivity: lastPlayedActivity ?? this.lastPlayedActivity,
    );
  }

  Map<String, Object> toMap() {
    return {
      'collectedIds': collectedIds.toList()..sort(),
      'exploredCategoryIds': exploredCategoryIds.toList()..sort(),
      'matchedCategoryIds': matchedCategoryIds.toList()..sort(),
      'quizCategoryIds': quizCategoryIds.toList()..sort(),
      'correctStreak': correctStreak,
      'lastPlayedCategoryId': ?lastPlayedCategoryId,
      'lastPlayedActivity': ?lastPlayedActivity,
    };
  }

  factory PlayProgress.fromMap(Map<String, Object?> map) {
    List<String> listOf(String key) {
      final value = map[key];
      if (value is List) {
        return value.whereType<String>().toList();
      }
      return const [];
    }

    Set<String> normalizeCategories(List<String> raw) {
      return raw.map(ClothesCategoryIds.normalize).toSet();
    }

    final lastCat = map['lastPlayedCategoryId'] as String?;

    return PlayProgress(
      collectedIds: Set<String>.from(listOf('collectedIds')),
      exploredCategoryIds: normalizeCategories(listOf('exploredCategoryIds')),
      matchedCategoryIds: normalizeCategories(listOf('matchedCategoryIds')),
      quizCategoryIds: normalizeCategories(listOf('quizCategoryIds')),
      correctStreak: map['correctStreak'] as int? ?? 0,
      lastPlayedCategoryId:
          lastCat == null ? null : ClothesCategoryIds.normalize(lastCat),
      lastPlayedActivity: map['lastPlayedActivity'] as String?,
    );
  }
}
