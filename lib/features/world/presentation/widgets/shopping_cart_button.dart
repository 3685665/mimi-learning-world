import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_surfaces.dart';
import '../../../../shared/widgets/play_stage.dart';
import '../../../../shared/widgets/soft_circle_button.dart';

/// Cart target for fly animations; shows how many items are inside.
class ShoppingCartButton extends StatelessWidget {
  const ShoppingCartButton({
    super.key,
    required this.itemCount,
    required this.cartKey,
  });

  final int itemCount;
  final GlobalKey cartKey;

  @override
  Widget build(BuildContext context) {
    final size = StageMetrics.maybeOf(context)?.buttonSize ?? 54;
    return KeyedSubtree(
      key: cartKey,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          SoftCircleButton(
            tooltip: 'Cart',
            icon: Icons.shopping_cart_rounded,
            background: AppSurfaces.frostedBlush,
            size: size,
            onPressed: () {},
          ),
          if (itemCount > 0)
            Positioned(
              right: -2,
              top: -2,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.mint,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: Text(
                    '$itemCount',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                        ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
