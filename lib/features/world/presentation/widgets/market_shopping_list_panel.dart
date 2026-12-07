import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/game/shopping_list_session.dart';
import '../../domain/models/world_product.dart';
import '../../l10n/world_copy.dart';
import 'market_panel_chrome.dart';
import 'product_art.dart';

/// The «Get these» list: one row per target, the next one to find glows.
///
/// Counting and the cart live in [MarketCartBar] underneath, so this card
/// only says what is still wanted.
class MarketShoppingListPanel extends StatelessWidget {
  const MarketShoppingListPanel({
    super.key,
    required this.session,
    required this.tint,
    this.compact = false,
    this.width,
    this.height,
  });

  final ShoppingListSession session;
  final Color tint;
  final bool compact;

  /// When set, constrains width (landscape column beside the shelf).
  final double? width;

  /// Full-height side card: rows spread inside without crowding the shelf.
  final double? height;

  @override
  Widget build(BuildContext context) {
    final activeId = session.activeTargetId;
    final h = height;
    final rowCount = session.targetIds.length.clamp(1, 9);
    // Fit the rows to the card: subtract the header and the gaps, and let the
    // picture grow with whatever is left (within a sane range).
    final headerBand = compact ? 40.0 : 46.0;
    final rowGap = compact ? 6.0 : 8.0;
    final padV = compact ? 16.0 : 20.0;
    final rowH = h == null
        ? (compact ? 44.0 : 52.0)
        : ((h - padV - headerBand - rowGap * (rowCount - 1)) / rowCount).clamp(
            36.0,
            compact ? 72.0 : 112.0,
          );
    final artSize = (rowH - 10).clamp(28.0, compact ? 56.0 : 88.0);

    final items = [
      for (final id in session.targetIds)
        SizedBox(
          height: rowH,
          child: _ListRow(
            key: ValueKey(id),
            product: session.product(id),
            label: session.product(id) == null
                ? ''
                : WorldCopy.product(context, id),
            done: session.isCollected(id),
            active: id == activeId,
            tint: tint,
            artSize: artSize,
            compact: compact,
          ),
        ),
    ];

    final body = Padding(
      padding: EdgeInsets.fromLTRB(10, compact ? 8 : 10, 10, compact ? 8 : 10),
      child: Column(
        mainAxisSize: h == null ? MainAxisSize.min : MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: headerBand - (compact ? 8 : 10),
            child: Row(
              children: [
                MarketPanelCartChip(
                  size: compact ? 32 : 36,
                  child: Icon(
                    Icons.checklist_rounded,
                    size: compact ? 20 : 22,
                    color: AppColors.ink.withValues(alpha: 0.78),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    WorldCopy.of(context, 'world_list_title'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: AppColors.ink.withValues(alpha: 0.88),
                      height: 1.1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: compact ? 8 : 10),
          if (h != null)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < items.length; i++) ...[
                    if (i > 0) SizedBox(height: rowGap),
                    items[i],
                  ],
                ],
              ),
            )
          else
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) SizedBox(height: rowGap),
              items[i],
            ],
        ],
      ),
    );

    final panel = DecoratedBox(
      decoration: marketPanelShellDecoration(tint: tint),
      child: body,
    );

    if (width != null || height != null) {
      return SizedBox(width: width, height: height, child: panel);
    }
    return panel;
  }
}

class _ListRow extends StatelessWidget {
  const _ListRow({
    super.key,
    required this.product,
    required this.label,
    required this.done,
    required this.active,
    required this.tint,
    required this.artSize,
    required this.compact,
  });

  final WorldProduct? product;
  final String label;
  final bool done;
  final bool active;
  final Color tint;
  final double artSize;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    if (product == null) {
      return const SizedBox.shrink();
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: active && !done
            ? tint.withValues(alpha: 0.28)
            : Colors.transparent,
        border: Border.all(
          color: active && !done
              ? tint.withValues(alpha: 0.7)
              : Colors.transparent,
          width: 2,
        ),
      ),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 280),
        opacity: done ? 0.5 : 1,
        child: Row(
          children: [
            _CheckDot(done: done, tint: tint),
            SizedBox(width: compact ? 6 : 8),
            ProductArt(
              product: product!,
              tint: tint,
              size: artSize,
              selected: false,
            ),
            if (label.isNotEmpty) ...[
              SizedBox(width: compact ? 6 : 8),
              Expanded(
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    fontSize: compact ? 14 : 16,
                    decoration: done ? TextDecoration.lineThrough : null,
                    color: done
                        ? AppColors.mutedInk.withValues(alpha: 0.5)
                        : AppColors.ink.withValues(alpha: 0.9),
                    height: 1.05,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CheckDot extends StatelessWidget {
  const _CheckDot({required this.done, required this.tint});

  final bool done;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done ? AppColors.success : Colors.white,
        border: Border.all(
          color: done ? AppColors.success : tint.withValues(alpha: 0.42),
          width: 2.4,
        ),
      ),
      child: done
          ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
          : null,
    );
  }
}
