import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/humanize_id.dart';
import '../../../data/repositories/game_catalog_repository.dart';
import '../../../shared/models/difficulty_level.dart';
import '../../../shared/widgets/child_shell.dart';

class GameIntroScreen extends ConsumerWidget {
  const GameIntroScreen({
    super.key,
    required this.categoryId,
    required this.gameId,
  });

  final String categoryId;
  final String gameId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogAsync = ref.watch(gameCatalogProvider);

    return ChildShell(
      title: 'Hazır mısın?',
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (doc) {
          final game = ref
              .read(gameCatalogRepositoryProvider)
              .findGame(doc, gameId);
          if (game == null) {
            return const Center(child: Text('Oyun bulunamadı'));
          }
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(
                  Icons.touch_app_rounded,
                  size: 72,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  humanizeId(game.id),
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Zaman yok. İstediğin kadar tekrarlayabilirsin.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const Spacer(),
                FilledButton(
                  onPressed: () => context.push(
                    '/game/$categoryId/$gameId/play',
                    extra: DifficultyLevel.beginner,
                  ),
                  child: const Text('Oyna'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}