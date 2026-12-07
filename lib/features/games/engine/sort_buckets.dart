import 'game_playbook.dart';
import 'gameplay_bundle.dart';

/// Which bucket (0..n-1) an item belongs to for themed sorting games.
int sortBucketIndex(GameplayItem item, GamePlayVariant variant) {
  final path = item.assetPath.toLowerCase();
  final id = item.id.toLowerCase();

  switch (variant) {
    case GamePlayVariant.sortColorShape:
      if (id.startsWith('color') || path.contains('color')) {
        return 0;
      }
      return 1;
    case GamePlayVariant.sortFruitVeg:
      if (path.contains('vegetable') || path.contains('/vegetables/')) {
        return 1;
      }
      return 0;
    case GamePlayVariant.sortLandAirSea:
      if (path.contains('/air/') ||
          path.contains('airplane') ||
          path.contains('helicopter') ||
          path.contains('balloon')) {
        return 1;
      }
      if (path.contains('/sea/') ||
          path.contains('boat') ||
          path.contains('ship') ||
          path.contains('submarine')) {
        return 2;
      }
      return 0;
    case GamePlayVariant.sortSeason:
      if (id.startsWith('season')) return 0;
      if (id.startsWith('weather')) return 1;
      return 2;
    case GamePlayVariant.sortHomeRooms:
      if (path.contains('bedroom') ||
          path.contains('bathroom') ||
          path.contains('kids_room')) {
        return 1;
      }
      return 0;
    case GamePlayVariant.sortHomeTidy:
      if (path.contains('kids_room') ||
          id.contains('toy') ||
          id.contains('box')) {
        return 0;
      }
      return 1;
    case GamePlayVariant.sortClothing:
      if (path.contains('/tops/') ||
          path.contains('/dress_up/') ||
          id.contains('shirt') ||
          id.contains('dress')) {
        return 0;
      }
      return 1;
    default:
      return 0;
  }
}

List<String> sortBucketLabels(GamePlayVariant variant, {bool turkish = false}) {
  if (turkish) {
    return switch (variant) {
      GamePlayVariant.sortFruitVeg => ['Meyve', 'Sebze'],
      GamePlayVariant.sortLandAirSea => ['Kara', 'Hava', 'Deniz'],
      GamePlayVariant.sortColorShape => ['Renk', 'Şekil'],
      GamePlayVariant.sortSeason => ['Mevsim', 'Hava', 'Zaman'],
      GamePlayVariant.sortHomeRooms => ['Salon / Mutfak', 'Yatak / Banyo'],
      GamePlayVariant.sortHomeTidy => ['Oyuncak kutusu', 'Odaya bırak'],
      GamePlayVariant.sortClothing => ['Üst giyim', 'Alt / dış'],
      _ => ['Grup A', 'Grup B'],
    };
  }
  return switch (variant) {
    GamePlayVariant.sortFruitVeg => ['Fruit', 'Vegetable'],
    GamePlayVariant.sortLandAirSea => ['Land', 'Air', 'Sea'],
    GamePlayVariant.sortColorShape => ['Color', 'Shape'],
    GamePlayVariant.sortSeason => ['Season', 'Weather', 'Time'],
    GamePlayVariant.sortHomeRooms => ['Living / Kitchen', 'Bed / Bath'],
    GamePlayVariant.sortHomeTidy => ['Toy box', 'Keep out'],
    GamePlayVariant.sortClothing => ['Tops', 'Bottoms / outer'],
    _ => ['Group A', 'Group B'],
  };
}

int bucketCountFor(GamePlayVariant variant) {
  if (variant == GamePlayVariant.sortLandAirSea) return 3;
  if (variant == GamePlayVariant.sortSeason) return 3;
  return 2;
}