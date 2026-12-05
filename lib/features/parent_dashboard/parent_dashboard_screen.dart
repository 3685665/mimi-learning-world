import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/mimi_colors.dart';
import '../../data/repositories/child_profile_repository.dart';
import '../../data/repositories/game_catalog_repository.dart';
import 'parent_gate.dart';

class ParentDashboardScreen extends ConsumerWidget {
  const ParentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final childId = ref.watch(activeChildIdProvider);
    final catalog = ref.watch(gameCatalogProvider);

    return Scaffold(
      backgroundColor: MimiColors.surface,
      appBar: AppBar(
        title: const Text('Ebeveyn paneli'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Skorlar gelişim değerlendirmesi değildir. Yalnızca oyun geçmişi.',
            style: TextStyle(color: MimiColors.text),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.tune_rounded),
            title: const Text('Duyusal ayarlar'),
            onTap: () => context.push('/settings'),
          ),
          ListTile(
            leading: const Icon(Icons.chat_bubble_outline_rounded),
            title: const Text('İletişim tahtası'),
            onTap: () => context.push('/communication'),
          ),
          ListTile(
            leading: const Icon(Icons.view_timeline_rounded),
            title: const Text('Görsel program'),
            onTap: () => context.push('/schedule'),
          ),
          ListTile(
            leading: const Icon(Icons.pin_rounded),
            title: const Text('PIN değiştir'),
            onTap: () => configureParentPin(context),
          ),
          const Divider(),
          Text(
            'Aktif profil: ${childId ?? "—"}',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          catalog.when(
            data: (doc) => Text('${doc.games.length} mini oyun yüklü'),
            loading: () => const Text('Katalog yükleniyor…'),
            error: (e, _) => Text('$e'),
          ),
        ],
      ),
    );
  }

  static Future<void> openGated(BuildContext context) async {
    if (await verifyParentPin(context) && context.mounted) {
      await context.push('/parent');
    }
  }
}