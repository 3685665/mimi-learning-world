import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/mimi_colors.dart';
import '../../core/utils/humanize_id.dart';
import '../../data/repositories/game_catalog_repository.dart';
import '../../features/parent_dashboard/parent_dashboard_screen.dart';
import '../../shared/widgets/child_shell.dart';

class MainWorldScreen extends ConsumerWidget {
  const MainWorldScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogAsync = ref.watch(gameCatalogProvider);

    return ChildShell(
      title: 'Mimi Dünyası',
      actions: [
        IconButton(
          tooltip: 'Ebeveyn',
          icon: const Icon(Icons.lock_outline_rounded),
          onPressed: () => ParentDashboardScreen.openGated(context),
        ),
        IconButton(
          icon: const Icon(Icons.favorite_rounded),
          onPressed: () => context.push('/favorites'),
        ),
        IconButton(
          icon: const Icon(Icons.spa_rounded),
          onPressed: () => context.push('/calm'),
        ),
      ],
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (doc) {
          final categories = [...doc.categories]
            ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.05,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final cat = categories[index];
              return Material(
                color: MimiColors.surface,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => context.push('/category/${cat.id}'),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.category_rounded,
                          size: 40,
                          color: MimiColors.secondary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          humanizeId(cat.id),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium,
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