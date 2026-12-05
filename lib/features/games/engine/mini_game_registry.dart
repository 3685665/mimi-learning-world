import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'game_config.dart';
import '../presentation/generic_mini_game_screen.dart';

typedef MiniGameBuilder = Widget Function(
  BuildContext context,
  GameConfig config,
  VoidCallback onCompleted,
);

final miniGameRegistryProvider = Provider<MiniGameRegistry>((ref) {
  return MiniGameRegistry();
});

class MiniGameRegistry {
  Widget buildPlaySurface({
    required BuildContext context,
    required GameConfig config,
    required VoidCallback onCompleted,
  }) {
    return GenericMiniGameScreen(
      config: config,
      onCompleted: onCompleted,
    );
  }
}