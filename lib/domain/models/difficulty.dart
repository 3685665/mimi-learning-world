import 'play_mode.dart';

enum DifficultyLevel { easy, medium, advanced }

abstract final class DifficultyRules {
  static int itemsPerRound(DifficultyLevel level) {
    return switch (level) {
      DifficultyLevel.easy => 3,
      DifficultyLevel.medium => 5,
      DifficultyLevel.advanced => 6,
    };
  }

  static double targetScale(DifficultyLevel level) {
    return switch (level) {
      DifficultyLevel.easy => 1.12,
      DifficultyLevel.medium => 1.0,
      DifficultyLevel.advanced => 0.9,
    };
  }

  static MatchPresentation presentation(DifficultyLevel level) {
    return switch (level) {
      DifficultyLevel.easy => MatchPresentation.silhouette,
      DifficultyLevel.medium => MatchPresentation.labeled,
      DifficultyLevel.advanced => MatchPresentation.listen,
    };
  }
}
