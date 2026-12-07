import 'package:flutter/material.dart';

import '../../../app/theme/mimi_colors.dart';
import '../../../core/l10n/product_copy.dart';
import '../../../shared/widgets/catalog_image.dart';
import '../engine/game_state.dart';

class GameTitleHeader extends StatelessWidget {
  const GameTitleHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
      textAlign: TextAlign.center,
    );
  }
}

class RoundDots extends StatelessWidget {
  const RoundDots({super.key, required this.round, required this.total});

  final int round;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final filled = i < round;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Icon(
            filled ? Icons.circle : Icons.circle_outlined,
            size: 14,
            color: filled
                ? MimiColors.success
                : MimiColors.text.withValues(alpha: 0.35),
          ),
        );
      }),
    );
  }
}

class FeedbackBanner extends StatelessWidget {
  const FeedbackBanner({super.key, required this.feedback});

  final GameFeedbackKind feedback;

  @override
  Widget build(BuildContext context) {
    if (feedback == GameFeedbackKind.neutral) {
      return const SizedBox(height: 28);
    }
    final text = feedback == GameFeedbackKind.correct
        ? 'Nice!'
        : "Let's try again";
    final color = feedback == GameFeedbackKind.correct
        ? MimiColors.success
        : MimiColors.softPink;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(color: color),
      ),
    );
  }
}

class PromptLine extends StatelessWidget {
  const PromptLine({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

class ItemImageTile extends StatelessWidget {
  const ItemImageTile({
    super.key,
    required this.assetPath,
    required this.productId,
    this.onTap,
    this.selected = false,
    this.silhouette = false,
    this.height = 120,
    this.showLabel = true,
  });

  final String assetPath;
  final String productId;
  final VoidCallback? onTap;
  final bool selected;
  final bool silhouette;
  final double height;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    Widget image = CatalogImage(
      assetPath: assetPath,
      emojiFallback: '⭐',
      borderRadius: BorderRadius.circular(16),
    );
    if (silhouette) {
      image = ColorFiltered(
        colorFilter: const ColorFilter.matrix(<double>[
          0.2, 0.2, 0.2, 0, 0,
          0.2, 0.2, 0.2, 0, 0,
          0.2, 0.2, 0.2, 0, 0,
          0, 0, 0, 1, 0,
        ]),
        child: image,
      );
    }

    final border = selected
        ? Border.all(color: MimiColors.primary, width: 3)
        : Border.all(color: Colors.transparent, width: 0);

    return Material(
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(border: border, borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: height, child: image),
              if (showLabel)
                Container(
                  color: MimiColors.surface,
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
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
      ),
    );
  }
}