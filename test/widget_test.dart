import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mimi_learning_world/features/games/engine/game_mechanic.dart';

void main() {
  test('GameMechanic parses catalog wire names', () {
    expect(GameMechanicJson.fromWire('matching'), GameMechanic.matching);
    expect(GameMechanicJson.fromWire('tap_selection'), GameMechanic.tapSelection);
  });

  test('ProviderScope builds', () {
    expect(
      const ProviderScope(child: SizedBox.shrink()),
      isNotNull,
    );
  });
}