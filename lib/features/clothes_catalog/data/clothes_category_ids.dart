/// Clothes category ids (play progress, catalog).
abstract final class ClothesCategoryIds {
  static const tops = 'tops';
  static const bottoms = 'bottoms';
  static const dresses = 'dresses';
  static const outerwear = 'outerwear';
  static const footwear = 'footwear';
  static const hatsHands = 'hats_hands';
  static const sleepwear = 'sleepwear';
  static const swimSport = 'swim_sport';
  static const dressUp = 'dress_up';

  static const legacyAliases = <String, String>{};

  static String normalize(String categoryId) {
    final trimmed = categoryId.trim();
    return legacyAliases[trimmed] ?? trimmed;
  }
}