import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../data/repositories/child_profile_repository.dart';
import '../../../data/repositories/game_catalog_repository.dart';
import '../../../data/repositories/game_session_repository.dart';
import '../../../shared/models/difficulty_level.dart';
import '../../../shared/widgets/child_shell.dart';
import '../engine/game_config.dart';
import '../engine/mini_game_registry.dart';

class GameplayScreen extends ConsumerStatefulWidget {
  const GameplayScreen({
    super.key,
    required this.categoryId,
    required this.gameId,
  });

  final String categoryId;
  final String gameId;

  @override
  ConsumerState<GameplayScreen> createState() => _GameplayScreenState();
}

class _GameplayScreenState extends ConsumerState<GameplayScreen> {
  String? _sessionId;

  @override
  void initState() {
    super.initState();
    Future.microtask(_startSession);
  }

  Future<void> _startSession() async {
    final childId = ref.read(activeChildIdProvider);
    if (childId == null) return;
    final session = await ref.read(gameSessionRepositoryProvider).start(
          childId: childId,
          gameId: widget.gameId,
        );
    if (mounted) setState(() => _sessionId = session.id);
  }

  Future<void> _complete() async {
    final childId = ref.read(activeChildIdProvider);
    final sessionId = _sessionId;
    if (childId != null && sessionId != null) {
      await ref.read(gameSessionRepositoryProvider).complete(
            sessionId: sessionId,
            childId: childId,
            gameId: widget.gameId,
          );
    }
    if (!mounted) return;
    context.go('/game/${widget.categoryId}/${widget.gameId}/complete');
  }

  @override
  Widget build(BuildContext context) {
    final catalogAsync = ref.watch(gameCatalogProvider);
    final difficulty = GoRouterState.of(context).extra is DifficultyLevel
        ? GoRouterState.of(context).extra! as DifficultyLevel
        : DifficultyLevel.beginner;

    return ChildShell(
      title: 'Oyun',
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (doc) {
          final definition = ref
              .read(gameCatalogRepositoryProvider)
              .findGame(doc, widget.gameId);
          if (definition == null) {
            return const Center(child: Text('Oyun bulunamadı'));
          }
          final config = GameConfig(
            definition: definition,
            difficulty: difficulty,
            localeCode: 'en',
          );
          return Padding(
            padding: const EdgeInsets.all(16),
            child: ref.watch(miniGameRegistryProvider).buildPlaySurface(
                  context: context,
                  config: config,
                  onCompleted: _complete,
                ),
          );
        },
      ),
    );
  }
}