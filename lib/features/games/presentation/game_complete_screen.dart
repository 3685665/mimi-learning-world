import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/mimi_colors.dart';
import '../../../core/utils/humanize_id.dart';
import '../../../shared/widgets/child_shell.dart';

class GameCompleteScreen extends StatelessWidget {
  const GameCompleteScreen({
    super.key,
    required this.categoryId,
    required this.gameId,
  });

  final String categoryId;
  final String gameId;

  @override
  Widget build(BuildContext context) {
    return ChildShell(
      title: 'Bitti',
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(Icons.check_circle_rounded, size: 80, color: MimiColors.success),
            const SizedBox(height: 16),
            Text(
              humanizeId(gameId),
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'İstersen tekrar oynayabilirsin.',
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            FilledButton(
              onPressed: () => context.go(
                '/game/$categoryId/$gameId/play',
              ),
              child: const Text('Tekrar'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => context.go('/category/$categoryId'),
              child: const Text('Kategoriye dön'),
            ),
          ],
        ),
      ),
    );
  }
}