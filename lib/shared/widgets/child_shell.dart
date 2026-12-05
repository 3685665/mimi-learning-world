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
                tooltip: 'Home',
                icon: const Icon(Icons.home_rounded),
                onPressed: () => context.go('/world'),
              )
            : null,
        actions: [
          ...?actions,
          IconButton(
            tooltip: 'Pause',
            icon: const Icon(Icons.pause_circle_outline_rounded),
            onPressed: () {
              showDialog<void>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Pause'),
                  content: const Text('Take your time. Come back when you are ready.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('OK'),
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