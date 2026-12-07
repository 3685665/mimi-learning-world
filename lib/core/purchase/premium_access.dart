import '../../data/catalogs/world_lands.dart';

/// Which categories a family can play without buying anything.
///
/// The first [WorldLands.freeAisleCount] word aisle stays free with every game
/// mode so a child can try the full play loop before a parent pays.
/// Every other aisle needs Premium
/// (subscription or lifetime unlock).
abstract final class PremiumAccess {
  /// First word aisles in [WorldLands.unlockOrder] stay free.
  static final Set<String> freeCategoryIds = {
    for (var i = 0;
        i < WorldLands.freeAisleCount && i < WorldLands.unlockOrder.length;
        i++)
      WorldLands.unlockOrder[i],
  };

  static bool isFree(String categoryId) => freeCategoryIds.contains(categoryId);

  static bool isLocked(String categoryId, {required bool unlocked}) {
    return !unlocked && !isFree(categoryId);
  }

  /// How many categories the unlock adds, for the paywall copy.
  static int get premiumCategoryCount {
    return WorldLands.unlockOrder.length - freeCategoryIds.length;
  }
}
