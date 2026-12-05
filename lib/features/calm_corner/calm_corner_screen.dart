import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/mimi_colors.dart';

class CalmCornerScreen extends StatelessWidget {
  const CalmCornerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MimiColors.background,
      appBar: AppBar(
        title: const Text('Sakin köşe'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.air_rounded, size: 80, color: MimiColors.primary),
            const SizedBox(height: 16),
            Text(
              'Sakin nefes',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                'Acele yok. Hazır olduğunda geri dönebilirsin.',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}