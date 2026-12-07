import '../../../domain/models/difficulty.dart';

/// Difficulty-aware tuning for calm toddler play in the market mini-games.
abstract final class WorldPlayRules {
  static int memoryPairCount(DifficultyLevel level) {
    return switch (level) {
      DifficultyLevel.easy => 3,
      DifficultyLevel.medium => 4,
      DifficultyLevel.advanced => 5,
    };
  }

  /// How long both cards stay face-up after a mismatch — easy mode gives more time
  /// to compare pictures before they flip back.
  static Duration memoryMismatchPeek(DifficultyLevel level) {
    return switch (level) {
      DifficultyLevel.easy => const Duration(milliseconds: 1100),
      DifficultyLevel.medium => const Duration(milliseconds: 900),
      DifficultyLevel.advanced => const Duration(milliseconds: 700),
    };
  }
}
