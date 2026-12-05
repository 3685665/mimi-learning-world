import 'game_config.dart';
import 'game_mechanic.dart';
import 'game_state.dart';

/// Shared contract for all 75 mini-games. Implementations live under
/// [features/games/] and are wired through [MiniGameRegistry].
abstract class MiniGame {
  String get id;

  String get categoryId;

  String get title;

  GameMechanic get mechanic;

  Future<void> initialize(GameConfig config);

  void start();

  void restart();

  void dispose();

  GameSessionState get state;
}

/// Placeholder base for scaffold builds until per-game widgets land.
abstract class MiniGameController {
  GameSessionState state = GameSessionState.initial;

  GameFeedbackKind lastFeedback = GameFeedbackKind.neutral;

  void markReady() => state = GameSessionState.ready;

  void markPlaying() => state = GameSessionState.playing;

  void markCompleted() => state = GameSessionState.completed;

  void neutralFeedback() => lastFeedback = GameFeedbackKind.neutral;

  void correctFeedback() => lastFeedback = GameFeedbackKind.correct;

  void tryAgainFeedback() => lastFeedback = GameFeedbackKind.tryAgain;
}