import '../../domain/models/play_mode.dart';
import '../../domain/models/signature_game_mode.dart';
import '../world/domain/models/world_game_mode.dart';

/// One activity a child can play inside a word aisle.
sealed class WorldPlayIntent {
  const WorldPlayIntent();

  PlayMode get backdropPlayMode => switch (this) {
        ClassicPlayIntent(:final mode) => mode,
        MarketGameIntent() => PlayMode.explore,
        SignatureGameIntent() => PlayMode.listen,
      };

  String get storageKey => switch (this) {
        ClassicPlayIntent(:final mode) => 'play.${mode.name}',
        MarketGameIntent(:final mode) => 'market.${mode.name}',
        SignatureGameIntent(:final mode) => 'signature.${mode.storageSegment}',
      };

  static WorldPlayIntent? fromStorageKey(String? key) {
    if (key == null) {
      return null;
    }
    final parts = key.split('.');
    if (parts.length != 2) {
      return null;
    }
    switch (parts[0]) {
      case 'play':
        for (final mode in PlayMode.values) {
          if (mode.name == parts[1]) {
            return ClassicPlayIntent(mode);
          }
        }
      case 'market':
        for (final mode in WorldGameModeId.values) {
          if (mode.name == parts[1]) {
            return MarketGameIntent(mode);
          }
        }
      case 'signature':
        for (final mode in SignatureGameModeId.values) {
          if (mode.storageSegment == parts[1]) {
            return SignatureGameIntent(mode);
          }
        }
    }
    return null;
  }

  /// Full launch carousel — 13 games, all categories.
  static const all = <WorldPlayIntent>[
    ClassicPlayIntent(PlayMode.explore),
    ClassicPlayIntent(PlayMode.listen),
    ClassicPlayIntent(PlayMode.match),
    ClassicPlayIntent(PlayMode.color),
    ClassicPlayIntent(PlayMode.puzzle),
    MarketGameIntent(WorldGameModeId.shoppingList),
    MarketGameIntent(WorldGameModeId.findTheProduct),
    MarketGameIntent(WorldGameModeId.memory),
    MarketGameIntent(WorldGameModeId.colorMatching),
    MarketGameIntent(WorldGameModeId.countProducts),
    MarketGameIntent(WorldGameModeId.sizeCompare),
    SignatureGameIntent(SignatureGameModeId.pictureWord),
    SignatureGameIntent(SignatureGameModeId.groupPhoto),
    SignatureGameIntent(SignatureGameModeId.wordSticker),
  ];

  @override
  bool operator ==(Object other) =>
      other is WorldPlayIntent && other.storageKey == storageKey;

  @override
  int get hashCode => storageKey.hashCode;
}

final class ClassicPlayIntent extends WorldPlayIntent {
  const ClassicPlayIntent(this.mode);

  final PlayMode mode;
}

final class MarketGameIntent extends WorldPlayIntent {
  const MarketGameIntent(this.mode);

  final WorldGameModeId mode;
}

final class SignatureGameIntent extends WorldPlayIntent {
  const SignatureGameIntent(this.mode);

  final SignatureGameModeId mode;
}
