import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_surfaces.dart';

class SoftCircleButton extends StatelessWidget {
  const SoftCircleButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.tooltip,
    this.background = AppSurfaces.frostedBlush,
    this.size = AppConstants.minTouchTarget,
  });

  final VoidCallback onPressed;
  final IconData icon;
  final String tooltip;
  final Color background;

  /// Diameter of the button. The landscape stage is short, so its header
  /// asks for 48 rather than the default 56.
  final double size;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: background,
        shape: const CircleBorder(),
        elevation: 1.5,
        shadowColor: const Color(0x22000000),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: SizedBox(
            width: size,
            height: size,
            child: Icon(icon, color: AppColors.ink, size: size * 0.46),
          ),
        ),
      ),
    );
  }
}
