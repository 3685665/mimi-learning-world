import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/assets/catalog_assets.dart';
import '../../../core/l10n/catalog_copy.dart';
import '../../../data/repositories/game_catalog_repository.dart';
import '../../../data/repositories/mimi_visuals_repository.dart';
import '../../../shared/widgets/catalog_image.dart';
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
    final visualsAsync = ref.watch(mimiVisualsProvider);

    return ChildShell(
      title: 'Ready?',
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (doc) {
          final game = ref
              .read(gameCatalogRepositoryProvider)
              .findGame(doc, gameId);
          if (game == null) {
            return const Center(child: Text('Game not found'));
          }
          final visuals = visualsAsync.asData?.value;
          final imagePath = visuals != null
              ? ref.read(mimiVisualsRepositoryProvider).gameAsset(
                    visuals,
                    categoryId: categoryId,
                    gameId: gameId,
                  )
              : CatalogAssets.gameImage(
                  categoryId: categoryId,
                  gameId: gameId,
                );
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Expanded(
                  child: CatalogImage(
                    assetPath: imagePath,
                    emojiFallback: '🎮',
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  CatalogCopy.game(context, game.id),
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  CatalogCopy.gameHowToPlay(
                    context,
                    game.id,
                    mechanicWire: game.mechanic,
                  ),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  Localizations.localeOf(context).languageCode == 'tr'
                      ? 'Zamanlayıcı yok. İstediğin kadar tekrar oynayabilirsin.'
                      : 'No timer. Play as many times as you like.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () =>
                      context.push('/game/$categoryId/$gameId/play'),
                  child: const Text('Play'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}