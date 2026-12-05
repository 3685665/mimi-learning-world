import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/mimi_colors.dart';

class ChildShell extends StatelessWidget {
  const ChildShell({
    super.key,
    required this.title,
    required this.body,
    this.actions,
    this.showHome = true,
  });

  final String title;
  final Widget body;
  final List<Widget>? actions;
  final bool showHome;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MimiColors.background,
      appBar: AppBar(
        title: Text(title),
        leading: showHome
            ? IconButton(
                tooltip: 'Ana dünya',
                icon: const Icon(Icons.home_rounded),
                onPressed: () => context.go('/world'),
              )
            : null,
        actions: [
          ...?actions,
          IconButton(
            tooltip: 'Duraklat',
            icon: const Icon(Icons.pause_circle_outline_rounded),
            onPressed: () {
              showDialog<void>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Ara'),
                  content: const Text('İstediğin zaman devam edebilirsin.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Tamam'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(child: body),
    );
  }
}