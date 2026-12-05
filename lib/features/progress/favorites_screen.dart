import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/widgets/child_shell.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const ChildShell(
      title: 'Favoriler',
      body: Center(
        child: Text('Favori oyunlar burada listelenecek.'),
      ),
    );
  }
}