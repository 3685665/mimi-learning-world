enum DifficultyLevel {
  beginner,
  intermediate,
  advanced,
}

extension DifficultyLevelWire on DifficultyLevel {
  String get wireName => name;

  static DifficultyLevel fromWire(String? value) {
    return DifficultyLevel.values.firstWhere(
      (d) => d.name == value,
      orElse: () => DifficultyLevel.beginner,
    );
  }

  int get optionCount => switch (this) {
        DifficultyLevel.beginner => 2,
        DifficultyLevel.intermediate => 4,
        DifficultyLevel.advanced => 6,
      };
}