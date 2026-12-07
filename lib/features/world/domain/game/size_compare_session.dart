import 'dart:math';

import '../../data/world_catalog.dart';
import '../models/world_product.dart';

/// Small, medium, and large copies of the same product.
enum SizeTier {
  small,
  medium,
  large;

  static const scaleByTier = <SizeTier, double>{
    SizeTier.small: 0.52,
    SizeTier.medium: 0.76,
    SizeTier.large: 1.0,
  };

  double get scale => scaleByTier[this]!;

  String get slotId => 'size_$name';
}

/// One product shown at three scales — match each picture to its shadow.
class SizeCompareSession {
  SizeCompareSession({
    required this.categoryId,
    required this.productId,
    required this.slotOrder,
    required this.trayOrder,
    required this.placedTiers,
    Random? random,
  }) : _random = random ?? Random();

  factory SizeCompareSession.newRound({
    required String categoryId,
    Random? random,
  }) {
    final rng = random ?? Random();
    final category = WorldCatalog.categoryById(categoryId);
    if (category == null || category.products.isEmpty) {
      return SizeCompareSession(
        categoryId: categoryId,
        productId: '',
        slotOrder: const [],
        trayOrder: const [],
        placedTiers: const {},
        random: rng,
      );
    }
    final pool = category.products.map((p) => p.id).toList()..shuffle(rng);
    final tiers = SizeTier.values.toList()..shuffle(rng);
    final tray = List<SizeTier>.from(tiers)..shuffle(rng);
    return SizeCompareSession(
      categoryId: categoryId,
      productId: pool.first,
      slotOrder: List<SizeTier>.unmodifiable(tiers),
      trayOrder: List<SizeTier>.unmodifiable(tray),
      placedTiers: const {},
      random: rng,
    );
  }

  final String categoryId;
  final String productId;
  final List<SizeTier> slotOrder;
  final List<SizeTier> trayOrder;
  final Set<SizeTier> placedTiers;
  final Random _random;

  bool get hasProduct => productId.isNotEmpty;

  bool get isComplete =>
      hasProduct && placedTiers.length >= SizeTier.values.length;

  List<SizeTier> get unplacedTray =>
      trayOrder.where((t) => !placedTiers.contains(t)).toList(growable: false);

  WorldProduct? get product =>
      productId.isEmpty ? null : WorldCatalog.productById(productId);

  bool isSlotFilled(SizeTier tier) => placedTiers.contains(tier);

  PlacementOutcome evaluate(SizeTier piece, SizeTier slot) {
    if (!hasProduct) {
      return PlacementOutcome.unknownItem;
    }
    if (placedTiers.contains(piece)) {
      return PlacementOutcome.alreadyPlaced;
    }
    return piece == slot
        ? PlacementOutcome.correct
        : PlacementOutcome.incorrect;
  }

  SizeCompareSession placeCorrect(SizeTier tier) {
    if (placedTiers.contains(tier)) {
      return this;
    }
    return SizeCompareSession(
      categoryId: categoryId,
      productId: productId,
      slotOrder: slotOrder,
      trayOrder: trayOrder,
      placedTiers: {...placedTiers, tier},
      random: _random,
    );
  }

  SizeCompareSession nextRound() {
    return SizeCompareSession.newRound(
      categoryId: categoryId,
      random: _random,
    );
  }
}

enum PlacementOutcome { correct, incorrect, alreadyPlaced, unknownItem }
