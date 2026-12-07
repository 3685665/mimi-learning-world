import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/progress/progress_scope.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_surfaces.dart';
import '../../core/theme/play_typography.dart';
import '../../data/catalogs/category_previews.dart';
import '../../data/catalogs/game_catalog.dart';
import '../../data/catalogs/world_lands.dart';
import '../../domain/models/mimi_mood.dart';
import '../../shared/widgets/home_atmosphere.dart' show CandyTitle, SweetTap;
import '../../shared/widgets/item_illustration.dart';
import '../../shared/widgets/mimi_greeter.dart';
import '../../shared/widgets/play_card.dart' show StarRow;
import '../../shared/widgets/soft_circle_button.dart';
import '../explore/explore_screen.dart';
import '../home/world_play.dart' show storybookRoute;
import '../world/data/world_backgrounds.dart';
import '../world/l10n/world_copy.dart';
import '../world/presentation/widgets/market_scene_backdrop.dart';
import '../world/presentation/widgets/market_shelf_plank.dart';

/// The sticker book: one shelf per aisle, every product a sticker slot.
///
/// Earned stickers are bright and tappable (they open that product's page in
/// Explore); the rest sit faded in place so a child can see what is still
/// out there to find.
class AlbumScreen extends StatelessWidget {
  const AlbumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = SettingsScope.of(context).settings;
    final motion = AppMotion.fromSettings(settings);
    final progress = ProgressScope.maybeOf(context)?.progress;
    final collected = progress?.collectedIds ?? const <String>{};

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        fit: StackFit.expand,
        children: [
          MarketSceneBackdrop(
            kind: MarketBackdropKind.aisleGallery,
            motion: motion,
            tintOverride: AppColors.lavender,
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compact = AppDimens.isCompactHeight(
                  constraints.maxHeight,
                );
                return Padding(
                  padding: AppDimens.screenInset(compact: compact),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          SoftCircleButton(
                            key: const Key('album-back'),
                            tooltip: l10n.close,
                            icon: Icons.arrow_back_rounded,
                            size: AppDimens.chromeButton(compact: compact),
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                          const SizedBox(width: AppDimens.md),
                          Expanded(
                            child: CandyTitle(
                              label: LearnCopy.of(context, 'album'),
                              motion: motion,
                              compact: compact,
                            ),
                          ),
                          const SizedBox(width: AppDimens.md),
                          _TotalBadge(
                            owned: collected.length,
                            total: GameCatalog.all.fold<int>(
                              0,
                              (n, c) => n + c.items.length,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: compact ? AppDimens.sm : AppDimens.md),
                      Expanded(
                        child: collected.isEmpty
                            ? _EmptyBook(motion: motion, compact: compact)
                            : DecoratedBox(
                                // A frosted page under the shelves keeps the
                                // stickers readable over the busy store scene.
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.42),
                                  borderRadius: BorderRadius.circular(
                                    AppDimens.radiusLg,
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    AppDimens.radiusLg,
                                  ),
                                  child: ListView.separated(
                                    padding: EdgeInsets.fromLTRB(
                                      AppDimens.sm,
                                      AppDimens.sm,
                                      AppDimens.sm,
                                      compact ? AppDimens.sm : AppDimens.md,
                                    ),
                                    itemCount: WorldLands.unlockOrder.length,
                                    separatorBuilder: (_, _) => SizedBox(
                                      height: compact
                                          ? AppDimens.sm
                                          : AppDimens.md,
                                    ),
                                    itemBuilder: (context, index) {
                                      final id = WorldLands.unlockOrder[index];
                                      return _StickerShelf(
                                        categoryId: id,
                                        collected: collected,
                                        stars: progress?.starsFor(id) ?? 0,
                                        motion: motion,
                                        compact: compact,
                                      );
                                    },
                                  ),
                                ),
                              ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TotalBadge extends StatelessWidget {
  const _TotalBadge({required this.owned, required this.total});

  final int owned;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(AppDimens.radiusPill),
        border: Border.all(
          color: AppColors.star.withValues(alpha: 0.7),
          width: 2,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, color: AppColors.star, size: 20),
          const SizedBox(width: 4),
          Text(
            '$owned / $total',
            style: context.playType.navTab.copyWith(shadows: const []),
          ),
        ],
      ),
    );
  }
}

class _EmptyBook extends StatelessWidget {
  const _EmptyBook({required this.motion, required this.compact});

  final AppMotion motion;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: MimiGreeter(
        motion: motion,
        speech: LearnCopy.of(context, 'albumEmpty'),
        size: compact ? 96 : 140,
        cloudWidth: 320,
        mood: MimiMood.encouraging,
      ),
    );
  }
}

/// One aisle: a little sign on the start side, then the sticker slots.
class _StickerShelf extends StatelessWidget {
  const _StickerShelf({
    required this.categoryId,
    required this.collected,
    required this.stars,
    required this.motion,
    required this.compact,
  });

  final String categoryId;
  final Set<String> collected;
  final int stars;
  final AppMotion motion;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final category = GameCatalog.byId(categoryId);
    final items = category.items;
    final owned = items.where((item) => collected.contains(item.id)).length;
    final tint = category.themeColor;
    final signWidth = compact ? 148.0 : 176.0;

    return MarketShelfPlank(
      tint: tint,
      padding: const EdgeInsets.fromLTRB(0, 0, 0, AppDimens.xs),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final slotsWidth = constraints.maxWidth - signWidth - AppDimens.sm;
          final gap = compact ? 4.0 : 6.0;
          final slot = ((slotsWidth - gap * (items.length - 1)) / items.length)
              .clamp(28.0, compact ? 60.0 : 84.0);
          return Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                width: signWidth,
                child: _AisleTag(
                  categoryId: categoryId,
                  title: WorldCopy.category(context, categoryId),
                  tint: tint,
                  owned: owned,
                  total: items.length,
                  stars: stars,
                  compact: compact,
                ),
              ),
              const SizedBox(width: AppDimens.sm),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    for (final (i, item) in items.indexed) ...[
                      if (i > 0) SizedBox(width: gap),
                      _StickerSlot(
                        itemId: item.id,
                        categoryId: categoryId,
                        owned: collected.contains(item.id),
                        size: slot,
                        tint: tint,
                        motion: motion,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AisleTag extends StatelessWidget {
  const _AisleTag({
    required this.categoryId,
    required this.title,
    required this.tint,
    required this.owned,
    required this.total,
    required this.stars,
    required this.compact,
  });

  final String categoryId;
  final String title;
  final Color tint;
  final int owned;
  final int total;
  final int stars;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimens.xs),
      padding: EdgeInsets.symmetric(
        horizontal: AppDimens.sm,
        vertical: compact ? AppDimens.xs : AppDimens.sm,
      ),
      decoration: BoxDecoration(
        color: AppSurfaces.woodSignCream,
        borderRadius: BorderRadius.circular(AppDimens.radiusSm),
        border: Border.all(
          color: AppSurfaces.woodLight.withValues(alpha: 0.85),
          width: 2,
        ),
        boxShadow: AppSurfaces.softLift(tint, strength: 0.6),
      ),
      child: Row(
        children: [
          ItemIllustration(
            itemId: CategoryPreviews.forCategory(categoryId),
            size: compact ? 30 : 40,
          ),
          const SizedBox(width: AppDimens.sm),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      title,
                      maxLines: 1,
                      style: context.playType.navTabCompact.copyWith(
                        shadows: const [],
                        color: AppColors.woodDeep,
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    StarRow(filled: stars, size: compact ? 11 : 13),
                    const Spacer(),
                    Text(
                      '$owned/$total',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.mutedInk,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StickerSlot extends StatelessWidget {
  const _StickerSlot({
    required this.itemId,
    required this.categoryId,
    required this.owned,
    required this.size,
    required this.tint,
    required this.motion,
  });

  final String itemId;
  final String categoryId;
  final bool owned;
  final double size;
  final Color tint;
  final AppMotion motion;

  @override
  Widget build(BuildContext context) {
    final sticker = Container(
      width: size,
      height: size,
      margin: const EdgeInsets.only(bottom: AppDimens.xs),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: owned ? Colors.white : Colors.white.withValues(alpha: 0.45),
        border: Border.all(
          color: owned ? tint.withValues(alpha: 0.9) : AppColors.starEmpty,
          width: owned ? 2.5 : 1.5,
        ),
        boxShadow: owned
            ? [
                BoxShadow(
                  color: tint.withValues(alpha: 0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ]
            : const [],
      ),
      padding: EdgeInsets.all(size * 0.12),
      child: Opacity(
        opacity: owned ? 1 : 0.3,
        child: ItemIllustration(itemId: itemId, size: size * 0.76),
      ),
    );
    if (!owned) {
      return sticker;
    }
    return Semantics(
      button: true,
      label: WorldCopy.product(context, itemId),
      child: SweetTap(
        motion: motion,
        depth: 0.1,
        onTap: () {
          Navigator.of(context).push(
            storybookRoute(
              context,
              ExploreScreen(categoryId: categoryId, startItemId: itemId),
            ),
          );
        },
        child: sticker,
      ),
    );
  }
}
