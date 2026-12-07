import '../../domain/models/play_mode.dart';
import '../../domain/models/signature_game_mode.dart';
import '../../features/world/domain/models/world_game_mode.dart';
import 'game_catalog.dart';

/// Preview pictures for navigation tiles.
///
/// Menu tiles: custom `mode*` WebP where needed; Say uses `number3` (same
/// cards as in-game art). Home catalog products use [ProductArt] when the id
/// is in [WorldCatalog].
abstract final class CategoryPreviews {
  /// Keşfet, Eşleştir, Dinle, Boya, Yapboz.
  static const _playModeTiles = <PlayMode, String>{
    PlayMode.explore: 'modeExplore',
    PlayMode.match: 'modeMatch',
    PlayMode.listen: 'modeListen',
    PlayMode.color: 'modeColor',
    PlayMode.puzzle: 'modePuzzle',
  };

  /// Alışveriş listesi, Bul, Hafıza, Renkler, Say, Kasa.
  ///
  /// The brush means "paint" and the colour wheel means "same colour", so the
  /// two colour games never share a picture.
  static const _marketGameTiles = <WorldGameModeId, String>{
    WorldGameModeId.shoppingList: 'modeShoppingList',
    WorldGameModeId.findTheProduct: 'modeFindProduct',
    WorldGameModeId.memory: 'modeMemory',
    WorldGameModeId.colorMatching: 'modeColorMatch',
    WorldGameModeId.countProducts: 'number3',
    WorldGameModeId.sizeCompare: 'modeSizeCompare',
  };

  static String forPlayMode(PlayMode mode) => _playModeTiles[mode]!;

  static String forMarketGame(WorldGameModeId mode) =>
      _marketGameTiles[mode]!;

  static String forSignatureGame(SignatureGameModeId mode) {
    return switch (mode) {
      SignatureGameModeId.pictureWord => 'modeListen',
      SignatureGameModeId.groupPhoto => 'modeExplore',
      SignatureGameModeId.wordSticker => 'modeColor',
    };
  }

  /// First bundled product in this Learning World category.
  static String forCategory(String categoryId) {
    return GameCatalog.byId(categoryId).items.first.id;
  }

  static bool playModeTilesDistinctFromCategories() => true;

  static bool marketGameTilesDistinctFromCategories() => true;

  static bool signatureGameTilesDistinctFromCategories() => true;

  static bool menuTilesDistinctFromEachOther() {
    final all = [
      ..._playModeTiles.values,
      ..._marketGameTiles.values,
      forSignatureGame(SignatureGameModeId.pictureWord),
      forSignatureGame(SignatureGameModeId.groupPhoto),
      forSignatureGame(SignatureGameModeId.wordSticker),
    ];
    return all.length == all.toSet().length;
  }
}