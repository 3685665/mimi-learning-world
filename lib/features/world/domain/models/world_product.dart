/// One item on a supermarket shelf.
class WorldProduct {
  const WorldProduct({
    required this.id,
    required this.categoryId,
    required this.localizationKey,
    required this.imageAsset,
    this.difficulty = 1,
  });

  final String id;
  final String categoryId;

  /// Key for [WorldCopy.product].
  final String localizationKey;

  final String imageAsset;

  /// Reserved for future adaptive rounds (1 = easiest).
  final int difficulty;
}
