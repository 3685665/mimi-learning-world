import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/models/world_product.dart';
import '../../l10n/world_copy.dart';
import 'market_count_badge.dart';
import 'market_panel_chrome.dart';
import 'market_toy_cart.dart';
import 'product_art.dart';

/// The child's cart: a toy cart with the collected products lined up in it.
///
/// Sits under the shopping list so the "what to get" and "what I have" live
/// in one column and the shelf keeps the rest of the screen. The cart icon
/// is the landing spot for the fly-to-cart animation ([cartKey]).
class MarketCartBar extends StatelessWidget {
  const MarketCartBar({
    super.key,
    required this.cartKey,
    required this.tint,
    required this.products,
    required this.totalSlots,
    this.compact = false,
  });

  final GlobalKey cartKey;
  final Color tint;
  final List<WorldProduct> products;
  final int totalSlots;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final filled = products.isNotEmpty;
    final thumb = compact ? 34.0 : 42.0;
    final cartSize = compact ? 36.0 : 44.0;

    return DecoratedBox(
      decoration: marketPanelShellDecoration(tint: tint, radius: 20),
      child: Padding(
        padding: EdgeInsets.fromLTRB(10, compact ? 6 : 8, 10, compact ? 6 : 8),
        child: Row(
          children: [
            KeyedSubtree(
              key: cartKey,
              child: MarketPanelCartChip(
                size: cartSize + 8,
                child: MarketToyCartIcon(
                  tint: tint,
                  filled: filled,
                  size: cartSize,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: SizedBox(
                height: thumb + 6,
                child: filled
                    ? ListView.separated(
                        scrollDirection: Axis.horizontal,
                        physics: const ClampingScrollPhysics(),
                        itemCount: products.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 6),
                        itemBuilder: (context, index) => Center(
                          child: ProductArt(
                            product: products[index],
                            tint: tint,
                            size: thumb,
                          ),
                        ),
                      )
                    : compact
                    ? Icon(
                        Icons.touch_app_rounded,
                        size: 24,
                        color: tint.withValues(alpha: 0.8),
                      )
                    : Center(
                        child: Text(
                          WorldCopy.of(context, 'world_cart_empty'),
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                fontWeight: FontWeight.w800,
                                height: 1.1,
                                color: AppColors.ink.withValues(alpha: 0.78),
                              ),
                        ),
                      ),
              ),
            ),
            if (totalSlots > 0) ...[
              const SizedBox(width: 6),
              MarketCountBadge(count: products.length, goal: totalSlots),
            ],
          ],
        ),
      ),
    );
  }
}
