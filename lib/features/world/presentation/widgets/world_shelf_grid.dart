import 'package:flutter/material.dart';

/// Shared product grid for shelf mini-games — consistent spacing and columns.
class WorldShelfGrid extends StatelessWidget {
  const WorldShelfGrid({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.maxColumns = 4,
    this.minColumns = 3,
    this.crossAxisCount,
    this.childAspectRatio = 0.82,
    this.padding = const EdgeInsets.fromLTRB(6, 2, 6, 8),
    this.spacing = 10,
    this.shrinkWrap = false,
    this.scrollPhysics,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final int maxColumns;
  final int minColumns;

  /// When set, overrides [minColumns] / [maxColumns] heuristics.
  final int? crossAxisCount;
  final double childAspectRatio;
  final EdgeInsets padding;
  final double spacing;
  final bool shrinkWrap;
  final ScrollPhysics? scrollPhysics;

  int _columnsFor(BuildContext context) {
    final h = MediaQuery.sizeOf(context).height;
    if (h < 380) {
      return minColumns;
    }
    if (itemCount <= 6) {
      return minColumns;
    }
    return maxColumns;
  }

  @override
  Widget build(BuildContext context) {
    final columns = crossAxisCount ?? _columnsFor(context);
    return GridView.builder(
      padding: padding,
      physics: scrollPhysics ??
          (shrinkWrap ? const NeverScrollableScrollPhysics() : null),
      shrinkWrap: shrinkWrap,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: spacing,
        crossAxisSpacing: spacing,
        childAspectRatio: childAspectRatio,
      ),
      itemCount: itemCount,
      itemBuilder: itemBuilder,
    );
  }
}
