import '../../domain/models/game_category.dart';
import 'learning_game_catalog.dart';

/// Playable categories for Clothes-style match / listen / market games.
abstract final class GameCatalog {
  static List<GameCategory> get all => LearningGameCatalog.categories;

  static GameCategory byId(String id) {
    return all.firstWhere(
      (category) => category.id == id,
      orElse: () => throw StateError('Unknown category: $id'),
    );
  }

  static GameCategory? maybeById(String id) {
    for (final category in all) {
      if (category.id == id) return category;
    }
    return null;
  }
}