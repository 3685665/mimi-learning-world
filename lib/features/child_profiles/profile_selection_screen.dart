import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/mimi_colors.dart';
import '../../data/repositories/child_profile_repository.dart';

class ProfileSelectionScreen extends ConsumerWidget {
  const ProfileSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profilesAsync = ref.watch(childProfilesProvider);

    return Scaffold(
      backgroundColor: MimiColors.background,
      appBar: AppBar(title: const Text('Kim oynuyor?')),
      body: profilesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (profiles) {
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              for (final p in profiles)
                Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: MimiColors.primary,
                      child: Text(p.displayName.characters.first),
                    ),
                    title: Text(p.displayName),
                    trailing: const Icon(Icons.arrow_forward_rounded),
                    onTap: () {
                      ref.read(activeChildIdProvider.notifier).state = p.id;
                      context.go('/world');
                    },
                  ),
                ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () async {
                  final repo = ref.read(childProfileRepositoryProvider);
                  final created = await repo.create(
                    displayName: 'Yeni profil ${profiles.length + 1}',
                  );
                  ref.read(activeChildIdProvider.notifier).state = created.id;
                  if (context.mounted) context.go('/world');
                },
                icon: const Icon(Icons.add_rounded),
                label: const Text('Profil ekle'),
              ),
            ],
          );
        },
      ),
    );
  }
}