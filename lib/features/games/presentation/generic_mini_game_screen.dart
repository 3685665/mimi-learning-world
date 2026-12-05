import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/mimi_colors.dart';
import '../../../core/assets/catalog_assets.dart';
import '../../../core/l10n/catalog_copy.dart';
import '../../../core/l10n/product_copy.dart';
import '../../../data/repositories/mimi_visuals_repository.dart';
import '../../../shared/models/difficulty_level.dart';
import '../../../shared/widgets/catalog_image.dart';
import '../engine/game_config.dart';
import '../engine/game_state.dart';

class GenericMiniGameScreen extends ConsumerStatefulWidget {
  const GenericMiniGameScreen({
    super.key,
    required this.config,
    required this.onCompleted,
  });

  final GameConfig config;
  final VoidCallback onCompleted;

  @override
  ConsumerState<GenericMiniGameScreen> createState() =>
      _GenericMiniGameScreenState();
}

class _GenericMiniGameScreenState extends ConsumerState<GenericMiniGameScreen> {
  GameFeedbackKind _feedback = GameFeedbackKind.neutral;
  int _step = 0;
  final int _stepsRequired = 2;

  void _onChoice(bool correct) {
    setState(() {
      _feedback =
          correct ? GameFeedbackKind.correct : GameFeedbackKind.tryAgain;
      if (correct) {
        _step++;
        if (_step >= _stepsRequired) {
          widget.onCompleted();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final definition = widget.config.definition;
    final visuals = ref.watch(mimiVisualsProvider).asData?.value;
    final visualsRepo = ref.read(mimiVisualsRepositoryProvider);
    final heroPath = visuals != null
        ? visualsRepo.gameAsset(
            visuals,
            categoryId: definition.categoryId,
            gameId: definition.id,
          )
        : CatalogAssets.gameImage(
            categoryId: definition.categoryId,
            gameId: definition.id,
          );
    final itemPaths = visuals != null
        ? visualsRepo.gameplayItems(
            visuals,
            categoryId: definition.categoryId,
            gameId: definition.id,
          )
        : List.filled(6, heroPath);
    final options = widget.config.difficulty.optionCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          CatalogCopy.game(context, definition.id),
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 140,
          child: CatalogImage(
            assetPath: heroPath,
            emojiFallback: '🎮',
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: options,
            itemBuilder: (context, index) {
              final path = itemPaths[index % itemPaths.length];
              final productId = path.split('/').last.split('.').first;
              return Material(
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  onTap: () => _onChoice(index == 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: CatalogImage(
                          assetPath: path,
                          emojiFallback: '⭐',
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                      Container(
                        color: MimiColors.surface,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 6,
                        ),
                        child: Text(
                          ProductCopy.name(context, productId),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        if (_feedback == GameFeedbackKind.tryAgain)
          const Text("Let's try again", textAlign: TextAlign.center),
        if (_feedback == GameFeedbackKind.correct)
          Text(
            'Nice!',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: MimiColors.success,
                ),
          ),
        const SizedBox(height: 12),
      ],
    );
  }
}