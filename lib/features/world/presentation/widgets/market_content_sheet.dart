import 'package:flutter/material.dart';

/// Readable plate for text-heavy market screens (checkout receipt), not full-stage blur.
class MarketContentSheet extends StatelessWidget {
  const MarketContentSheet({
    super.key,
    required this.child,
    this.tint,
    this.padding = const EdgeInsets.fromLTRB(12, 10, 12, 10),
    this.expand = false,
  });

  final Widget child;
  final Color? tint;
  final EdgeInsets padding;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final accent = tint ?? Theme.of(context).colorScheme.primary;
    final body = Padding(padding: padding, child: child);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xF5FFFCF8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withValues(alpha: 0.42), width: 2.5),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.14),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(17.5),
        child: expand
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [Expanded(child: body)],
              )
            : body,
      ),
    );
  }
}
