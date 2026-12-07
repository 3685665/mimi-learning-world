import 'package:flutter/material.dart';

/// Wood-style shelf lip — makes product rows read as a market shelf.
class MarketShelfPlank extends StatelessWidget {
  const MarketShelfPlank({
    super.key,
    required this.child,
    this.tint,
    this.padding = const EdgeInsets.fromLTRB(6, 6, 6, 2),
    this.expandChild = false,
  });

  final Widget child;
  final Color? tint;
  final EdgeInsets padding;

  /// When true, [child] fills space above the shelf lip (for scrollable racks).
  final bool expandChild;

  @override
  Widget build(BuildContext context) {
    final accent = tint ?? Theme.of(context).colorScheme.primary;
    final body = Padding(padding: padding, child: child);
    return Column(
      mainAxisSize: expandChild ? MainAxisSize.max : MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (expandChild) Expanded(child: body) else body,
        MarketShelfLip(tint: accent),
      ],
    );
  }
}

class MarketShelfLip extends StatelessWidget {
  const MarketShelfLip({super.key, required this.tint});

  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 11,
      margin: const EdgeInsets.fromLTRB(2, 0, 2, 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(tint, const Color(0xFF8B7355), 0.55)!,
            const Color(0xFF6B5344),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
    );
  }
}
