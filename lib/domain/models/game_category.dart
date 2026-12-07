import 'package:flutter/material.dart';

import 'game_item.dart';

class GameCategory {
  const GameCategory({
    required this.id,
    required this.themeColor,
    required this.items,
  });

  final String id;
  final Color themeColor;
  final List<GameItem> items;
}
