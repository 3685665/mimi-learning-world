import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_surfaces.dart';

/// Shared cream card shell for shopping-list UI panels.
BoxDecoration marketPanelShellDecoration({
  required Color tint,
  double radius = 22,
}) {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(radius),
    color: const Color(0xFFFFF9F4),
    border: Border.all(color: tint.withValues(alpha: 0.32), width: 2),
    boxShadow: AppSurfaces.softLift(tint),
  );
}

/// Cart pictogram in a soft peach tile (mockup headers).
class MarketPanelCartChip extends StatelessWidget {
  const MarketPanelCartChip({
    super.key,
    required this.child,
    this.size = 44,
  });

  final Widget child;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFFF9E2CC),
              Color.lerp(AppColors.peach, const Color(0xFFF5D0A8), 0.45)!,
            ],
          ),
          border: Border.all(color: Colors.white.withValues(alpha: 0.85), width: 2),
          boxShadow: [
            BoxShadow(
              color: AppColors.peach.withValues(alpha: 0.35),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(child: child),
      ),
    );
  }
}
