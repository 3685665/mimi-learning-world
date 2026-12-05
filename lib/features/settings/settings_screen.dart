import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme/mimi_colors.dart';
import '../../data/repositories/child_profile_repository.dart';
import '../../data/repositories/sensory_settings_repository.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final childId = ref.watch(activeChildIdProvider);
    if (childId == null) {
      return const Scaffold(
        body: Center(child: Text('Profil seçilmedi')),
      );
    }

    final sensoryAsync = ref.watch(sensorySettingsProvider(childId));

    return Scaffold(
      backgroundColor: MimiColors.background,
      appBar: AppBar(title: const Text('Ayarlar')),
      body: sensoryAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (s) {
          return ListView(
            children: [
              SwitchListTile(
                title: const Text('Ses efektleri'),
                value: s.soundEnabled,
                onChanged: (v) => ref
                    .read(sensorySettingsRepositoryProvider)
                    .updateSound(childId, v),
              ),
              SwitchListTile(
                title: const Text('Sesli yönergeler'),
                value: s.voiceEnabled,
                onChanged: (v) => ref
                    .read(sensorySettingsRepositoryProvider)
                    .updateVoice(childId, v),
              ),
              SwitchListTile(
                title: const Text('Müzik'),
                value: s.musicEnabled,
                onChanged: (v) => ref
                    .read(sensorySettingsRepositoryProvider)
                    .updateMusic(childId, v),
              ),
              SwitchListTile(
                title: const Text('Az hareket'),
                value: s.reducedMotion,
                onChanged: (v) => ref
                    .read(sensorySettingsRepositoryProvider)
                    .updateReducedMotion(childId, v),
              ),
              SwitchListTile(
                title: const Text('Titreşim (varsayılan kapalı)'),
                value: s.hapticEnabled,
                onChanged: (v) => ref
                    .read(sensorySettingsRepositoryProvider)
                    .updateHaptics(childId, v),
              ),
            ],
          );
        },
      ),
    );
  }
}