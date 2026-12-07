import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../domain/game/group_photo_layout.dart';
import '../../../../domain/game/group_photo_roster.dart';
import '../../../world/data/world_catalog.dart';
import '../../../world/domain/models/world_product.dart';
import '../../../world/presentation/widgets/product_art.dart';

/// Unified mise-en-scène group-photo JPG with tap targets aligned to [GroupPhotoCast].
class GroupPhotoStage extends StatelessWidget {
  const GroupPhotoStage({
    super.key,
    required this.categoryId,
    required this.motion,
    this.onTapPerson,
    this.targetItemId,
    this.wrongPersonId,
    this.wrongTick = 0,
    this.highlightPersonId,
  });

  final String categoryId;
  final AppMotion motion;
  final ValueChanged<String>? onTapPerson;
  /// Item the round asks for — tap regions for this id win overlapping hits.
  final String? targetItemId;
  final String? wrongPersonId;
  final int wrongTick;
  final String? highlightPersonId;

  static const _designSize = GroupPhotoLayout.designSize;

  void _handleTap(Offset designLocal, List<String> roster) {
    if (onTapPerson == null) {
      return;
    }
    final index = GroupPhotoLayout.hitSlotIndex(
      designLocal,
      categoryId: categoryId,
      roster: roster,
      preferItemId: targetItemId,
    );
    if (index == null || index >= roster.length) {
      return;
    }
    onTapPerson!(roster[index]);
  }

  @override
  Widget build(BuildContext context) {
    final roster = GroupPhotoRoster.castIds(categoryId);
    final slots = GroupPhotoLayout.slotsFor(categoryId);

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFFFFF8F2),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: FittedBox(
          fit: BoxFit.contain,
          alignment: Alignment.center,
          child: SizedBox(
            width: _designSize.width,
            height: _designSize.height,
            child: Builder(
              builder: (layerContext) {
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapUp: (details) {
                    final box =
                        layerContext.findRenderObject() as RenderBox?;
                    if (box == null) {
                      return;
                    }
                    _handleTap(
                      box.globalToLocal(details.globalPosition),
                      roster,
                    );
                  },
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: Image.asset(
                          WorldCatalog.groupPhotoAsset(categoryId),
                          fit: BoxFit.fill,
                          filterQuality: FilterQuality.medium,
                          errorBuilder: (context, error, stackTrace) {
                        return _GroupPhotoComposite(
                          categoryId: categoryId,
                          roster: roster,
                          slots: slots,
                        );
                          },
                        ),
                      ),
                      for (var i = 0;
                          i < roster.length && i < slots.length;
                          i++)
                        _PersonFeedbackOverlay(
                          personId: roster[i],
                          slot: slots[i],
                          motion: motion,
                          wrong: wrongPersonId == roster[i],
                          wrongTick:
                              wrongPersonId == roster[i] ? wrongTick : 0,
                          highlight: highlightPersonId == roster[i],
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Fallback when the unified group-photo JPG is not bundled yet.
class _GroupPhotoComposite extends StatelessWidget {
  const _GroupPhotoComposite({
    required this.categoryId,
    required this.roster,
    required this.slots,
  });

  final String categoryId;
  final List<String> roster;
  final List<({double x, double y, double height})> slots;

  @override
  Widget build(BuildContext context) {
    final category = WorldCatalog.categoryById(categoryId);
    final tint = category?.themeColor ?? const Color(0xFFC8E4FF);
    final products = {
      for (final p in category?.products ?? const <WorldProduct>[])
        p.id: p,
    };

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFB9E6FC), Color(0xFFFFF4E8)],
        ),
      ),
      child: Stack(
        children: [
          for (var i = 0; i < roster.length && i < slots.length; i++)
            Builder(
              builder: (context) {
                final product = products[roster[i]];
                if (product == null) {
                  return const SizedBox.shrink();
                }
                final rect = GroupPhotoLayout.hitRect(slots[i]);
                return Positioned(
                  left: rect.left,
                  top: rect.top,
                  width: rect.width,
                  height: rect.height,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: ProductArt(
                      product: product,
                      tint: tint,
                      size: rect.shortestSide * 0.92,
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _PersonFeedbackOverlay extends StatelessWidget {
  const _PersonFeedbackOverlay({
    required this.personId,
    required this.slot,
    required this.motion,
    required this.wrong,
    required this.wrongTick,
    required this.highlight,
  });

  final String personId;
  final ({double x, double y, double height}) slot;
  final AppMotion motion;
  final bool wrong;
  final int wrongTick;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final rect = GroupPhotoLayout.hitRect(slot);
    final w = rect.width;
    final h = rect.height;
    final radius = w * 0.22;

    Widget child = const SizedBox.expand();

    if (highlight) {
      child = DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(
            color: const Color(0xFF6DBE5E).withValues(alpha: 0.9),
            width: 3,
          ),
        ),
        child: child,
      );
    }

    if (wrong && wrongTick > 0 && !motion.isQuiet) {
      child = TweenAnimationBuilder<double>(
        key: ValueKey('gp-wrong-$personId-$wrongTick'),
        tween: Tween(begin: 0, end: 1),
        duration: motion.wiggle,
        builder: (context, t, inner) {
          final shake = t >= 1 ? 0.0 : (t * 12).floor().isOdd ? 4.0 : -4.0;
          return Transform.translate(
            offset: Offset(shake * (1 - t), 0),
            child: inner,
          );
        },
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: const Color(0xFFE87878).withValues(alpha: 0.85),
              width: 3,
            ),
          ),
          child: child,
        ),
      );
    }

    return Positioned(
      left: rect.left,
      top: rect.top,
      width: w,
      height: h,
      child: IgnorePointer(child: child),
    );
  }
}
