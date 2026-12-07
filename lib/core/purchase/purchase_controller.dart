import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../storage/entitlement_storage.dart';

/// What the purchase flow is doing, so the paywall can show the right state.
enum PurchasePhase {
  /// Nothing in flight.
  idle,

  /// Talking to the store for the first time.
  loading,

  /// A purchase is open, including the store's own confirmation sheet.
  buying,

  /// Looking for an earlier purchase to bring back.
  restoring,

  /// The store could not be reached, for example on a device without it.
  unavailable,
}

/// The three premium plans shown on the paywall.
enum PremiumPlan {
  monthly,
  yearly,
  lifetime,
}

/// Decides whether a purchase the store reported should really unlock the app.
///
/// The default trusts the platform, which is the usual trade-off for an app
/// with no server. When a backend exists, swap in an implementation that posts
/// [PurchaseDetails.verificationData] to it and returns its answer; nothing
/// else in the app needs to change.
abstract class PurchaseVerifier {
  const PurchaseVerifier();

  Future<bool> verify(PurchaseDetails purchase);
}

/// Accepts a purchase when it is for a product we sell and carries a receipt.
///
/// This blocks the obvious nonsense (an empty receipt, a foreign product id)
/// without pretending to be cryptographic verification.
class LocalPurchaseVerifier extends PurchaseVerifier {
  const LocalPurchaseVerifier();

  @override
  Future<bool> verify(PurchaseDetails purchase) async {
    if (!StoreCatalog.sells(purchase.productID)) {
      return false;
    }
    return purchase.verificationData.serverVerificationData.isNotEmpty ||
        purchase.verificationData.localVerificationData.isNotEmpty;
  }
}

/// Every product the app sells, spelled identically in both store consoles.
abstract final class StoreCatalog {
  /// Auto-renewing monthly subscription.
  static const monthly = 'mimikids_clothes_premium_monthly';

  /// Auto-renewing yearly subscription (7-day free trial via store intro offer).
  static const yearly = 'mimikids_clothes_premium_yearly';

  /// One-time lifetime unlock. Kept as the original product id.
  static const lifetime = 'mimikids_clothes_unlock_all';

  /// Alias used by older call sites and tests.
  static const unlockAll = lifetime;

  static const all = <String>{monthly, yearly, lifetime};

  /// Products that open every world when owned or active.
  static const unlocksEverything = all;

  static const subscriptions = <String>{monthly, yearly};

  static bool sells(String productId) => all.contains(productId);

  static bool isSubscription(String productId) =>
      subscriptions.contains(productId);

  static bool isLifetime(String productId) => productId == lifetime;

  static String productIdFor(PremiumPlan plan) => switch (plan) {
        PremiumPlan.monthly => monthly,
        PremiumPlan.yearly => yearly,
        PremiumPlan.lifetime => lifetime,
      };

  static PremiumPlan? planFor(String productId) => switch (productId) {
        monthly => PremiumPlan.monthly,
        yearly => PremiumPlan.yearly,
        lifetime => PremiumPlan.lifetime,
        _ => null,
      };
}

/// Owns premium: monthly, yearly (with store trial), or lifetime.
///
/// Lifetime stays unlocked forever once granted. Subscriptions are re-checked
/// on restore; if the store reports nothing and the cache was only a
/// subscription, access is cleared. Local [EntitlementStorage] only avoids a
/// flash of locked content on the first frame.
class PurchaseController extends ChangeNotifier {
  PurchaseController({
    required this.storage,
    InAppPurchase? store,
    PurchaseVerifier verifier = const LocalPurchaseVerifier(),
    bool unlocked = false,
    EntitlementSource source = EntitlementSource.none,
  }) : _store = store ?? InAppPurchase.instance,
       _verifier = verifier,
       _unlocked = unlocked,
       _source = unlocked ? source : EntitlementSource.none;

  /// How long to wait for a restore before telling the parent nothing came
  /// back. The store stays silent when the account never bought anything.
  static const _restoreTimeout = Duration(seconds: 10);

  final EntitlementStorage storage;
  final InAppPurchase _store;
  final PurchaseVerifier _verifier;

  StreamSubscription<List<PurchaseDetails>>? _subscription;
  Timer? _restoreTimer;

  bool _unlocked;
  EntitlementSource _source;
  bool _storeReachable = false;
  final Map<String, ProductDetails> _products = {};
  PurchasePhase _phase = PurchasePhase.idle;
  String? _failure;
  var _restoreFoundNothing = false;
  var _grantSeenThisSession = false;
  PremiumPlan _selectedPlan = PremiumPlan.yearly;

  /// True when every world and mode is available.
  bool get unlocked => _unlocked;

  /// Whether unlock came from lifetime or an active subscription cache.
  EntitlementSource get source => _source;

  bool get storeReachable => _storeReachable;

  /// Plan the parent has highlighted on the paywall.
  PremiumPlan get selectedPlan => _selectedPlan;

  /// Store product for [plan], once the store has described it.
  ProductDetails? productFor(PremiumPlan plan) =>
      _products[StoreCatalog.productIdFor(plan)];

  /// Selected plan product, if loaded.
  ProductDetails? get product => productFor(_selectedPlan);

  /// Localised price for the selected plan, empty until known.
  String get price => product?.price ?? '';

  /// True when at least one sellable product arrived from the store.
  bool get hasAnyProduct => _products.isNotEmpty;

  PurchasePhase get phase => _phase;

  bool get busy =>
      _phase == PurchasePhase.loading ||
      _phase == PurchasePhase.buying ||
      _phase == PurchasePhase.restoring;

  /// Set when the last action failed, for example a network problem.
  String? get failure => _failure;

  /// Set when a restore completed without finding an earlier purchase.
  bool get restoreFoundNothing => _restoreFoundNothing;

  /// Whether the selected plan can be offered at all.
  bool get canBuy =>
      !_unlocked &&
      _storeReachable &&
      productFor(_selectedPlan) != null &&
      !busy;

  void selectPlan(PremiumPlan plan) {
    if (_selectedPlan == plan) {
      return;
    }
    _selectedPlan = plan;
    notifyListeners();
  }

  Future<void> initialise() async {
    final snapshot = await storage.loadSnapshot();
    _unlocked = snapshot.unlocked;
    _source = snapshot.source;
    _setPhase(PurchasePhase.loading);

    try {
      _storeReachable = await _store.isAvailable();
    } catch (_) {
      _storeReachable = false;
    }

    if (!_storeReachable) {
      _setPhase(PurchasePhase.unavailable);
      return;
    }

    _subscription = _store.purchaseStream.listen(
      _handlePurchases,
      onError: (Object error) {
        _failure = error.toString();
        _setPhase(PurchasePhase.idle);
      },
    );

    await _loadProducts();
    _setPhase(PurchasePhase.idle);

    // Play answers silently, so a purchase made on another device or before a
    // reinstall comes back on the stream above without bothering anyone. On
    // iOS the same call can raise an App Store sign-in sheet, which must never
    // greet a child at launch, so there it waits for the parent to tap
    // "Restore" on the paywall.
    if (defaultTargetPlatform == TargetPlatform.android) {
      try {
        await restore();
      } catch (_) {}
    }
  }

  Future<void> _loadProducts() async {
    try {
      final response = await _store.queryProductDetails(StoreCatalog.all);
      _products
        ..clear()
        ..addEntries(
          response.productDetails.map((details) => MapEntry(details.id, details)),
        );
      if (_products.isEmpty && response.error != null) {
        _failure = response.error!.message;
      }
    } catch (error) {
      _failure = error.toString();
    }
  }

  /// Asks the store again for prices when the first attempt at launch came
  /// back empty. The paywall calls this when it opens.
  Future<void> refreshProduct() async {
    if (_products.length == StoreCatalog.all.length || !_storeReachable || busy) {
      return;
    }
    _failure = null;
    _setPhase(PurchasePhase.loading);
    await _loadProducts();
    _setPhase(PurchasePhase.idle);
  }

  /// Buys the currently selected plan, or [plan] when given.
  Future<void> buy([PremiumPlan? plan]) async {
    final target = plan ?? _selectedPlan;
    if (plan != null) {
      selectPlan(plan);
    }
    final details = productFor(target);
    if (details == null || _unlocked || busy) {
      return;
    }
    _failure = null;
    _restoreFoundNothing = false;
    _setPhase(PurchasePhase.buying);
    try {
      await _store.buyNonConsumable(
        purchaseParam: PurchaseParam(productDetails: details),
      );
    } catch (error) {
      _failure = error.toString();
      _setPhase(PurchasePhase.idle);
    }
  }

  Future<void> restore() async {
    if (busy || !_storeReachable) {
      return;
    }
    _failure = null;
    _restoreFoundNothing = false;
    _grantSeenThisSession = false;
    _setPhase(PurchasePhase.restoring);

    _restoreTimer?.cancel();
    _restoreTimer = Timer(_restoreTimeout, () {
      unawaited(_finishRestoreTimeout());
    });

    try {
      await _store.restorePurchases();
    } catch (error) {
      _failure = error.toString();
      _restoreTimer?.cancel();
      _setPhase(PurchasePhase.idle);
    }
  }

  Future<void> _finishRestoreTimeout() async {
    if (_phase != PurchasePhase.restoring) {
      return;
    }
    if (!_grantSeenThisSession && _source != EntitlementSource.lifetime) {
      await _clearSubscriptionCache();
    }
    _restoreFoundNothing = !_unlocked;
    _setPhase(PurchasePhase.idle);
  }

  Future<void> _clearSubscriptionCache() async {
    if (!_unlocked && _source == EntitlementSource.none) {
      return;
    }
    if (_source == EntitlementSource.lifetime) {
      return;
    }
    _unlocked = false;
    _source = EntitlementSource.none;
    await storage.save(unlocked: false, source: EntitlementSource.none);
  }

  Future<void> _handlePurchases(List<PurchaseDetails> purchases) async {
    var lifetimeGranted = false;
    var subscriptionGranted = false;
    var settled = false;

    for (final purchase in purchases) {
      switch (purchase.status) {
        case PurchaseStatus.pending:
          _setPhase(PurchasePhase.buying);
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          if (StoreCatalog.unlocksEverything.contains(purchase.productID) &&
              await _verifier.verify(purchase)) {
            _grantSeenThisSession = true;
            if (StoreCatalog.isLifetime(purchase.productID)) {
              lifetimeGranted = true;
            } else {
              subscriptionGranted = true;
            }
          }
          settled = true;
        case PurchaseStatus.error:
          _failure = purchase.error?.message;
          settled = true;
        case PurchaseStatus.canceled:
          settled = true;
      }

      // Both stores keep re-delivering a purchase until it is acknowledged.
      if (purchase.pendingCompletePurchase) {
        try {
          await _store.completePurchase(purchase);
        } catch (_) {}
      }
    }

    if (lifetimeGranted || subscriptionGranted) {
      final nextSource = lifetimeGranted || _source == EntitlementSource.lifetime
          ? EntitlementSource.lifetime
          : EntitlementSource.subscription;
      final changed = !_unlocked || _source != nextSource;
      _unlocked = true;
      _source = nextSource;
      if (changed) {
        await storage.save(unlocked: true, source: nextSource);
      }
    }

    if (settled) {
      _restoreTimer?.cancel();
      if (_phase == PurchasePhase.restoring &&
          !_grantSeenThisSession &&
          _source != EntitlementSource.lifetime) {
        await _clearSubscriptionCache();
        _restoreFoundNothing = !_unlocked;
      } else {
        _restoreFoundNothing = false;
      }
      _setPhase(PurchasePhase.idle);
    } else {
      notifyListeners();
    }
  }

  void _setPhase(PurchasePhase phase) {
    _phase = phase;
    notifyListeners();
  }

  @override
  void dispose() {
    _restoreTimer?.cancel();
    _subscription?.cancel();
    super.dispose();
  }
}
