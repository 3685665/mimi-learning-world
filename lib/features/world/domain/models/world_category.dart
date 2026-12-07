import 'package:flutter/material.dart';

import 'world_product.dart';

class WorldCategory {
  const WorldCategory({
    required this.id,
    required this.localizationKey,
    required this.iconAsset,
    required this.themeColor,
    required this.products,
  });

  final String id;
  final String localizationKey;
  final String iconAsset;
  final Color themeColor;
  final List<WorldProduct> products;
}
