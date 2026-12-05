enum GameMechanic {
  matching,
  dragAndDrop,
  tapSelection,
  sorting,
  sequencing,
  shadowMatching,
  memory,
  puzzle,
  multipleChoice,
  simulation,
  communication,
  counting,
}

extension GameMechanicJson on GameMechanic {
  String get wireName => switch (this) {
        GameMechanic.matching => 'matching',
        GameMechanic.dragAndDrop => 'drag_and_drop',
        GameMechanic.tapSelection => 'tap_selection',
        GameMechanic.sorting => 'sorting',
        GameMechanic.sequencing => 'sequencing',
        GameMechanic.shadowMatching => 'shadow_matching',
        GameMechanic.memory => 'memory',
        GameMechanic.puzzle => 'puzzle',
        GameMechanic.multipleChoice => 'multiple_choice',
        GameMechanic.simulation => 'simulation',
        GameMechanic.communication => 'communication',
        GameMechanic.counting => 'counting',
      };

  static GameMechanic? fromWire(String? value) {
    if (value == null || value.isEmpty) return null;
    for (final m in GameMechanic.values) {
      if (m.wireName == value) return m;
    }
    return null;
  }
}