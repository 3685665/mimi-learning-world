import 'package:flutter/material.dart';

import '../../app/theme/mimi_colors.dart';

class CommunicationBoardScreen extends StatelessWidget {
  const CommunicationBoardScreen({super.key});

  static const _defaultCards = [
    'Evet',
    'Hayır',
    'Mola',
    'Yardım',
    'Su',
    'Bitti',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('İletişim tahtası')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemCount: _defaultCards.length,
        itemBuilder: (context, index) {
          return Material(
            color: MimiColors.softPink.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {},
              child: Center(
                child: Text(
                  _defaultCards[index],
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}