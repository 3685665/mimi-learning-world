import '../../data/catalogs/game_catalog.dart';
import '../models/game_item.dart';
import 'group_photo_cast.dart';

/// Characters in the unified mise-en-scène painting (slot index = cast order).
abstract final class GroupPhotoRoster {
  static const visibleCount = 10;

  static List<GameItem> visibleItems(List<GameItem> items) {
    if (items.length <= visibleCount) {
      return List<GameItem>.unmodifiable(items);
    }
    return List<GameItem>.unmodifiable(items.take(visibleCount));
  }

  /// Cast for [categoryId] — matches [tools/group_photo_cast.json] / prompt art.
  static List<GameItem> castForCategory(String categoryId) {
    final byId = {
      for (final item in GameCatalog.byId(categoryId).items) item.id: item,
    };
    return [
      for (final id in GroupPhotoCast.ids(categoryId))
        byId[id] ?? GameItem(id: id, categoryId: categoryId),
    ];
  }

  static List<String> castIds(String categoryId) {
    return GroupPhotoCast.ids(categoryId);
  }
}
