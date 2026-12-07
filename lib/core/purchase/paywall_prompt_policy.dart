import 'package:shared_preferences/shared_preferences.dart';

import '../../data/catalogs/world_lands.dart';
import 'premium_access.dart';

/// When to show the purchase screen after a child taps a locked aisle.
///
/// Families should try the free starter zone first; the paywall opens on a lock tap
/// after that zone was opened once, or from grown-up settings.
abstract final class PaywallPromptPolicy {
  static const minFreeAislesBeforeLockPaywall = 1;

  static const _visitedKey = 'mimikids_clothes.engagement.freeAislesVisited';
  static const _legacyVisitedKey =
      'mimikids_home.engagement.freeHabitatsVisited';

  static Future<Set<String>> _loadVisited() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      var raw = prefs.getStringList(_visitedKey);
      if (raw == null) {
        final legacy = prefs.getStringList(_legacyVisitedKey);
        if (legacy != null) {
          raw = legacy;
          await prefs.setStringList(_visitedKey, legacy);
        }
      }
      if (raw == null) {
        return {};
      }
      return raw.toSet();
    } catch (_) {
      return {};
    }
  }

  /// Records a successful visit to a free aisle (home menu entry).
  static Future<void> markFreeAisleVisited(String categoryId) async {
    if (!PremiumAccess.isFree(categoryId)) {
      return;
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      final visited = await _loadVisited();
      if (visited.contains(categoryId)) {
        return;
      }
      visited.add(categoryId);
      await prefs.setStringList(_visitedKey, visited.toList());
    } catch (_) {
      // Engagement hints are best-effort only.
    }
  }

  /// True when tapping a premium lock may open the paywall (after caregiver gate).
  static Future<bool> shouldOfferPaywallOnPremiumLock() async {
    final visited = await _loadVisited();
    if (visited.length >= minFreeAislesBeforeLockPaywall) {
      return true;
    }
    // Still allow if every free aisle in the catalog was opened once.
    final freeIds = PremiumAccess.freeCategoryIds;
    if (freeIds.isNotEmpty && visited.containsAll(freeIds)) {
      return true;
    }
    return false;
  }

  /// For tests and diagnostics.
  static int get freeAisleSlots => WorldLands.freeAisleCount;
}
