import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_motion.dart';
import '../../data/catalogs/world_lands.dart';
import 'home_menu_reference_layout.dart';
import 'home_menu_scenery.dart';
import 'home_menu_widgets.dart';

/// Interactive habitat menu: full-bleed meadow + paged category carousel + dock.
class HomeMenuStage extends StatefulWidget {
  const HomeMenuStage({
    super.key,
    required this.motion,
    required this.categoryLabel,
    required this.onOpenCategory,
    required this.categoryDimmed,
    required this.categoryBadge,
    required this.starsFor,
    required this.stickersLabel,
    required this.todayLabel,
    required this.grownUpLabel,
    required this.onStickers,
    required this.onToday,
    required this.onGrownUp,
    this.includeBackdrop = true,
  });

  final AppMotion motion;
  final String Function(String categoryId) categoryLabel;
  final ValueChanged<String> onOpenCategory;
  final bool Function(String categoryId) categoryDimmed;
  final Widget? Function(String categoryId, int index) categoryBadge;
  final int Function(String categoryId) starsFor;
  final String stickersLabel;
  final String todayLabel;
  final String grownUpLabel;
  final VoidCallback onStickers;
  final VoidCallback onToday;
  final VoidCallback onGrownUp;
  final bool includeBackdrop;

  @override
  State<HomeMenuStage> createState() => _HomeMenuStageState();
}

class _HomeMenuStageState extends State<HomeMenuStage> {
  PageController? _pages;
  double? _viewportFraction;

  @override
  void dispose() {
    _pages?.dispose();
    super.dispose();
  }

  PageController _controller(double viewportFraction) {
    if (_pages == null || _viewportFraction != viewportFraction) {
      _pages?.dispose();
      _pages = PageController(viewportFraction: viewportFraction);
      _viewportFraction = viewportFraction;
    }
    return _pages!;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.symmetric(vertical: 6),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final screen = Size(constraints.maxWidth, constraints.maxHeight);
          final ids = WorldLands.unlockOrder;
          const minimalChrome = true;
          final metrics = HomeMenuReferenceLayout.categorySlideMetrics(
            screen,
            categoryCount: ids.length,
            minimalTopChrome: minimalChrome,
          );
          final controller = _controller(metrics.viewportFraction);
          final dockSlots = HomeMenuReferenceLayout.dockButtonRects(
            screen,
            viewportOnly: minimalChrome,
          );
          final lane = metrics.lane;
          final gap = metrics.categorySlideGap;
          final perSlide = metrics.categoriesPerSlide;

          return Stack(
            fit: StackFit.expand,
            clipBehavior: Clip.none,
            children: [
              if (widget.includeBackdrop)
                Positioned.fill(
                  child: HomeMenuPlateBackdrop(
                    motion: widget.motion,
                    simple: true,
                  ),
                ),
              Positioned.fromRect(
                rect: lane,
                child: PageView.builder(
                  key: const Key('home-category-carousel'),
                  controller: controller,
                  clipBehavior: Clip.none,
                  padEnds: true,
                  itemCount: metrics.pageCount,
                  itemBuilder: (context, page) {
                    final start = page * perSlide;
                    return _CategoryCarouselPage(
                      controller: controller,
                      pageIndex: page,
                      motion: widget.motion,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: gap / 2),
                        child: _CategorySlide(
                          motion: widget.motion,
                          cardAxis: metrics.cardAxis,
                          gap: gap,
                          categoriesPerSlide: perSlide,
                          startIndex: start,
                          categoryIds: ids,
                          categoryLabel: widget.categoryLabel,
                          starsFor: widget.starsFor,
                          categoryDimmed: widget.categoryDimmed,
                          categoryBadge: widget.categoryBadge,
                          onOpenCategory: widget.onOpenCategory,
                        ),
                      ),
                    );
                  },
                ),
              ),
              for (var i = 0; i < dockSlots.length; i++)
                Positioned.fromRect(
                  rect: dockSlots[i],
                  child: HomeMenuUtilityDockSlot(
                    motion: widget.motion,
                    slotIndex: i,
                    stickersLabel: widget.stickersLabel,
                    todayLabel: widget.todayLabel,
                    grownUpLabel: widget.grownUpLabel,
                    onStickers: widget.onStickers,
                    onToday: widget.onToday,
                    onGrownUp: widget.onGrownUp,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Depth / parallax while swiping category pages (respects reduced motion).
class _CategoryCarouselPage extends StatelessWidget {
  const _CategoryCarouselPage({
    required this.controller,
    required this.pageIndex,
    required this.motion,
    required this.child,
  });

  final PageController controller;
  final int pageIndex;
  final AppMotion motion;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (motion.isQuiet) return child;
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final page = controller.page ?? controller.initialPage.toDouble();
        final delta = page - pageIndex;
        final abs = delta.abs().clamp(0.0, 1.0);
        final focus = Curves.easeOutCubic.transform(1 - abs);
        final scale = 0.9 + focus * 0.1;
        final opacity = 0.68 + focus * 0.32;
        return Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: Offset(delta * -18, (1 - focus) * 10),
            child: Transform.scale(
              scale: scale,
              alignment: Alignment.center,
              child: child,
            ),
          ),
        );
      },
      child: child,
    );
  }
}

class _CategorySlide extends StatelessWidget {
  const _CategorySlide({
    required this.motion,
    required this.cardAxis,
    required this.gap,
    required this.categoriesPerSlide,
    required this.startIndex,
    required this.categoryIds,
    required this.categoryLabel,
    required this.starsFor,
    required this.categoryDimmed,
    required this.categoryBadge,
    required this.onOpenCategory,
  });

  final AppMotion motion;
  final Axis cardAxis;
  final double gap;
  final int categoriesPerSlide;
  final int startIndex;
  final List<String> categoryIds;
  final String Function(String categoryId) categoryLabel;
  final int Function(String categoryId) starsFor;
  final bool Function(String categoryId) categoryDimmed;
  final Widget? Function(String categoryId, int index) categoryBadge;
  final ValueChanged<String> onOpenCategory;

  @override
  Widget build(BuildContext context) {
    final end = math.min(
      startIndex + categoriesPerSlide,
      categoryIds.length,
    );
    final slice = categoryIds.sublist(startIndex, end);
    final children = <Widget>[];
    for (var i = 0; i < categoriesPerSlide; i++) {
      if (i > 0) {
        children.add(
          cardAxis == Axis.vertical
              ? SizedBox(height: gap)
              : SizedBox(width: gap),
        );
      }
      if (i < slice.length) {
        final globalIndex = startIndex + i;
        final id = slice[i];
        children.add(
          Expanded(
            child: Transform.scale(
              scaleX: HomeMenuReferenceLayout.categoryCardWidthScale,
              scaleY: 1,
              alignment: Alignment.center,
              child: HomeAisleCard(
                motion: motion,
                index: globalIndex,
                categoryId: id,
                label: categoryLabel(id),
                stars: starsFor(id),
                dimmed: categoryDimmed(id),
                badge: categoryBadge(id, globalIndex),
                onTap: () => onOpenCategory(id),
                referenceAligned: true,
              ),
            ),
          ),
        );
      } else {
        children.add(const Expanded(child: SizedBox.shrink()));
      }
    }
    return Flex(
      direction: cardAxis,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }
}