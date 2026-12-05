import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/assets/catalog_assets.dart';
import '../../core/l10n/catalog_copy.dart';
import '../../data/repositories/game_catalog_repository.dart';
import '../../data/repositories/mimi_visuals_repository.dart';
import '../../features/parent_dashboard/parent_dashboard_screen.dart';
import '../../shared/widgets/catalog_image.dart';
import '../../shared/widgets/child_shell.dart';

class MainWorldScreen extends ConsumerWidget {
  const MainWorldScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogAsync = ref.watch(gameCatalogProvider);
    final visualsAsync = ref.watch(mimiVisualsProvider);

    return ChildShell(
      title: 'Mimi World',
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (doc) {
          final visuals = visualsAsync.asData?.value;
          final visualsRepo = ref.read(mimiVisualsRepositoryProvider);
          final categories = [...doc.categories]
            ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.88,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final cat = categories[index];
              final imagePath = visuals != null
                  ? visualsRepo.categoryAsset(visuals, cat.id)
                  : CatalogAssets.categoryImage(cat.id);
              return Material(
                elevation: 0,
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  onTap: () => context.push('/category/${cat.id}'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: CatalogImage(
                          assetPath: imagePath,
                          emojiFallback: '🎮',
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(
                          CatalogCopy.category(context, cat.id),
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                        ),
                      ),
                    ],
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