import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/assets/catalog_assets.dart';
import '../../core/l10n/catalog_copy.dart';
import '../../data/repositories/game_catalog_repository.dart';
import '../../data/repositories/mimi_visuals_repository.dart';
import '../../shared/widgets/catalog_image.dart';
import '../../shared/widgets/child_shell.dart';
import '../games/engine/game_config.dart';
import '../games/engine/game_mechanic.dart';

class CategoryDetailScreen extends ConsumerWidget {
  const CategoryDetailScreen({super.key, required this.categoryId});

  final String categoryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogAsync = ref.watch(gameCatalogProvider);
    final visualsAsync = ref.watch(mimiVisualsProvider);

    return ChildShell(
      title: CatalogCopy.category(context, categoryId),
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (doc) {
          final visuals = visualsAsync.asData?.value;
          final visualsRepo = ref.read(mimiVisualsRepositoryProvider);
          final games = ref
              .read(gameCatalogRepositoryProvider)
              .gamesForCategory(doc, categoryId);
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: games.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final game = games[index];
              final imagePath = visuals != null
                  ? visualsRepo.gameAsset(
                      visuals,
                      categoryId: categoryId,
                      gameId: game.id,
                    )
                  : CatalogAssets.gameImage(
                      categoryId: categoryId,
                      gameId: game.id,
                    );
              return Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => context.push(
                    '/game/$categoryId/${game.id}/intro',
                  ),
                  child: SizedBox(
                    height: 100,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 100,
                          height: 100,
                          child: CatalogImage(
                            assetPath: imagePath,
                            emojiFallback: '🎮',
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  CatalogCopy.game(context, game.id),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  game.mechanicEnum.wireName.replaceAll(
                                    '_',
                                    ' ',
                                  ),
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(right: 12),
                          child: Icon(Icons.play_circle_fill_rounded, size: 36),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}