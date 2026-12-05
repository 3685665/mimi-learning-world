import 'package:flutter/material.dart';

import '../../app/theme/mimi_colors.dart';

class VisualScheduleScreen extends StatelessWidget {
  const VisualScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Görsel program')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _StepTile(title: 'Kahvaltı', done: true),
          _StepTile(title: 'Oyun', done: false),
          _StepTile(title: 'Mola', done: false),
          const SizedBox(height: 16),
          const Text(
            'Öğeler ebeveyn panelinden düzenlenecek (Drift: visual_schedule_items).',
          ),
        ],
      ),
    );
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({required this.title, required this.done});

  final String title;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: done ? MimiColors.success.withValues(alpha: 0.25) : MimiColors.surface,
      child: ListTile(
        leading: Icon(
          done ? Icons.check_circle_rounded : Icons.circle_outlined,
          color: done ? MimiColors.success : MimiColors.text,
        ),
        title: Text(title),
      ),
    );
  }
}