import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/assets/catalog_assets.dart';
import '../../core/l10n/catalog_copy.dart';
import '../../core/l10n/product_copy.dart';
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
          final products = visuals?.productsForCategory(categoryId) ?? const [];

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (products.isNotEmpty) ...[
                Text(
                  'Learn these items',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 0.82,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return Column(
                      children: [
                        Expanded(
                          child: CatalogImage(
                            assetPath: product.asset,
                            emojiFallback: '⭐',
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          ProductCopy.name(context, product.id),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 20),
                Text(
                  'Mini games',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 10),
              ],
              ...[
                for (var i = 0; i < games.length; i++) ...[
                  if (i > 0) const SizedBox(height: 10),
                  _GameTile(
                    game: games[i],
                    categoryId: categoryId,
                    imagePath: visuals != null
                        ? visualsRepo.gameAsset(
                            visuals,
                            categoryId: categoryId,
                            gameId: games[i].id,
                          )
                        : CatalogAssets.gameImage(
                            categoryId: categoryId,
                            gameId: games[i].id,
                          ),
                  ),
                ],
              ],
            ],
          );
        },
      ),
    );
  }
}

class _GameTile extends StatelessWidget {
  const _GameTile({
    required this.game,
    required this.categoryId,
    required this.imagePath,
  });

  final GameDefinition game;
  final String categoryId;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/game/$categoryId/${game.id}/intro'),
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
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        game.mechanicEnum.wireName.replaceAll('_', ' '),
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
  }
}