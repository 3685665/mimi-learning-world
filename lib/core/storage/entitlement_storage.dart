import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// How the device thinks premium was opened.
///
/// Lifetime stays forever. Subscription is only a cache until the next store
/// restore proves the period is still active.
enum EntitlementSource {
  none,
  lifetime,
  subscription,
}

/// Cached premium state for painting the first frame without a flash of locks.
class EntitlementSnapshot {
  const EntitlementSnapshot({
    required this.unlocked,
    required this.source,
  });

  const EntitlementSnapshot.locked()
      : unlocked = false,
        source = EntitlementSource.none;

  final bool unlocked;
  final EntitlementSource source;
}

/// Remembers on this device that premium was opened.
///
/// This is a cache, not the source of truth. The stores are, and every launch
/// asks them again through `PurchaseController`. A subscription cache is
/// cleared when restore finds nothing; a lifetime cache is not.
class EntitlementStorage {
  static const _unlockedKey = 'mimikids_clothes.entitlement.unlockAll';
  static const _sourceKey = 'mimikids_clothes.entitlement.source';
  static const _legacyUnlockedKey = 'mimikids_home.entitlement.unlockAll';
  static const _legacySourceKey = 'mimikids_home.entitlement.source';

  Future<EntitlementSnapshot> loadSnapshot() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      var unlocked = prefs.getBool(_unlockedKey);
      var raw = prefs.getString(_sourceKey);

      if (unlocked == null) {
        final legacyUnlocked = prefs.getBool(_legacyUnlockedKey);
        if (legacyUnlocked == true) {
          unlocked = true;
          raw ??= prefs.getString(_legacySourceKey);
          await prefs.setBool(_unlockedKey, true);
          if (raw != null) {
            await prefs.setString(_sourceKey, raw);
          }
        } else {
          unlocked = false;
        }
      }

      final source = _parseSource(raw, unlocked: unlocked);
      if (!unlocked) {
        return const EntitlementSnapshot.locked();
      }
      return EntitlementSnapshot(unlocked: true, source: source);
    } catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          library: 'entitlement_storage',
          context: ErrorDescription('while loading the purchase state'),
        ),
      );
      return const EntitlementSnapshot.locked();
    }
  }

  /// Convenience for call sites that only need the boolean cache.
  Future<bool> load() async => (await loadSnapshot()).unlocked;

  Future<void> save({
    required bool unlocked,
    required EntitlementSource source,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_unlockedKey, unlocked);
      if (!unlocked || source == EntitlementSource.none) {
        await prefs.remove(_sourceKey);
      } else {
        await prefs.setString(_sourceKey, source.name);
      }
    } catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          library: 'entitlement_storage',
          context: ErrorDescription('while saving the purchase state'),
        ),
      );
    }
  }

  static EntitlementSource _parseSource(String? raw, {required bool unlocked}) {
    if (!unlocked) {
      return EntitlementSource.none;
    }
    return switch (raw) {
      'lifetime' => EntitlementSource.lifetime,
      'subscription' => EntitlementSource.subscription,
      // Older builds only stored the boolean; treat as lifetime so we never
      // revoke a one-time purchase that predates this field.
      _ => EntitlementSource.lifetime,
    };
  }
}