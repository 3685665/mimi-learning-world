import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Teal pill showing collected progress (e.g. 0/3).
class MarketCountBadge extends StatelessWidget {
  const MarketCountBadge({
    super.key,
    required this.count,
    required this.goal,
  });

  final int count;
  final int goal;

  @override
  Widget build(BuildContext context) {
    final done = goal > 0 && count >= goal;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: done
            ? AppColors.mint.withValues(alpha: 0.95)
            : AppColors.mint.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.mint.withValues(alpha: 0.28),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Text(
          '$count/$goal',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w900,
                color: AppColors.ink,
                height: 1,
              ),
        ),
      ),
    );
  }
}
