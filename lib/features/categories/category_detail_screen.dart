import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/humanize_id.dart';
import '../../data/repositories/game_catalog_repository.dart';
import '../games/engine/game_config.dart';
import '../games/engine/game_mechanic.dart';
import '../../shared/widgets/child_shell.dart';

class CategoryDetailScreen extends ConsumerWidget {
  const CategoryDetailScreen({super.key, required this.categoryId});

  final String categoryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogAsync = ref.watch(gameCatalogProvider);

    return ChildShell(
      title: humanizeId(categoryId),
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (doc) {
          final games = ref
              .read(gameCatalogRepositoryProvider)
              .gamesForCategory(doc, categoryId);
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: games.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final game = games[index];
              return Card(
                child: ListTile(
                  minTileHeight: 56,
                  title: Text(humanizeId(game.id)),
                  subtitle: Text(
                    game.mechanicEnum.wireName.replaceAll('_', ' '),
                  ),
                  trailing: const Icon(Icons.play_circle_fill_rounded),
                  onTap: () => context.push(
                    '/game/$categoryId/${game.id}/intro',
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