import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_motion.dart';

/// Tap target for one Mimi coin denomination.
class MimiCoinChip extends StatefulWidget {
  const MimiCoinChip({
    super.key,
    required this.value,
    required this.onTap,
    this.compact = false,
    this.size,
    this.motion,
    this.enabled = true,
    this.bumpTick = 0,
  });

  final int value;
  final VoidCallback onTap;
  final bool compact;
  final double? size;
  final AppMotion? motion;
  final bool enabled;
  final int bumpTick;

  @override
  State<MimiCoinChip> createState() => _MimiCoinChipState();
}

class _MimiCoinChipState extends State<MimiCoinChip>
    with SingleTickerProviderStateMixin {
  late AnimationController _pop;
  late Animation<double> _scalePop;

  @override
  void initState() {
    super.initState();
    _pop = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _scalePop = Tween<double>(begin: 1.0, end: 1.14).animate(
      CurvedAnimation(parent: _pop, curve: Curves.elasticOut),
    );
  }

  @override
  void didUpdateWidget(covariant MimiCoinChip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.bumpTick != oldWidget.bumpTick && widget.bumpTick > 0) {
      _pop.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _pop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size ?? (widget.compact ? 40.0 : 64.0);
    final isCompactVisual = widget.compact || size < 52;
    final motion = widget.motion;
    final useMotion = motion != null && !motion.isQuiet;

    return Semantics(
      button: true,
      enabled: widget.enabled,
      label: '${widget.value}',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.enabled ? widget.onTap : null,
          customBorder: const CircleBorder(),
          child: AnimatedBuilder(
            animation: _pop,
            builder: (context, child) {
              final s = useMotion ? _scalePop.value : 1.0;
              return Transform.scale(scale: s, child: child);
            },
            child: Opacity(
              opacity: widget.enabled ? 1 : 0.42,
              child: SizedBox(
                width: size,
                height: size,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFF8E8A8),
                        AppColors.softYellow,
                        Color(0xFFE6C25A),
                      ],
                    ),
                    border: Border.all(
                      color: const Color(0xFFD4A843),
                      width: isCompactVisual ? 1.5 : 2.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.colorSwatches['colorGold']!
                            .withValues(alpha: widget.enabled ? 0.4 : 0.15),
                        blurRadius: isCompactVisual ? 4 : 8,
                        offset: Offset(0, isCompactVisual ? 2 : 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (!isCompactVisual)
                        Text(
                          'M',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink.withValues(alpha: 0.45),
                            height: 0.9,
                          ),
                        ),
                      Text(
                        '${widget.value}',
                        style: TextStyle(
                          fontSize: isCompactVisual ? 16 : 24,
                          fontWeight: FontWeight.w900,
                          color: AppColors.ink,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small coin shown in the payment tray.
class MimiCoinBadge extends StatelessWidget {
  const MimiCoinBadge({super.key, required this.value, this.motion});

  final int value;
  final AppMotion? motion;

  @override
  Widget build(BuildContext context) {
    return MimiCoinChip(
      value: value,
      onTap: () {},
      compact: true,
      enabled: false,
      motion: motion,
    );
  }
}
