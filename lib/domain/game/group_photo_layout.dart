import 'dart:ui';

import 'group_photo_home_layouts.dart';

/// Tap targets and asset pipeline layout for group photos (see tools/group_photo_layout.json).
abstract final class GroupPhotoLayout {
  static const designSize = Size(1024, 576);

  /// Foot anchor (x, y) and max character height, normalized to the 1024×576 artboard.
  static const slots = <({double x, double y, double height})>[
    (x: 162 / 1024, y: 272 / 576, height: 98 / 576),
    (x: 336 / 1024, y: 268 / 576, height: 102 / 576),
    (x: 512 / 1024, y: 265 / 576, height: 106 / 576),
    (x: 688 / 1024, y: 268 / 576, height: 102 / 576),
    (x: 862 / 1024, y: 272 / 576, height: 98 / 576),
    (x: 162 / 1024, y: 448 / 576, height: 128 / 576),
    (x: 336 / 1024, y: 452 / 576, height: 132 / 576),
    (x: 512 / 1024, y: 455 / 576, height: 136 / 576),
    (x: 688 / 1024, y: 452 / 576, height: 132 / 576),
    (x: 862 / 1024, y: 448 / 576, height: 128 / 576),
  ];

  /// Wider/taller than the painted figure — unified watercolors vary in size and pose.
  static const hitWidthScale = 1.28;
  static const hitHeightScale = 1.48;

  /// Max distance (design px) from body center when the tap misses every box.
  static const hitSlopRadius = 112.0;

  /// Default grid or per-aisle anchors from [tools/clothes_group_photo_layout.json].
  static List<({double x, double y, double height})> slotsFor(String? categoryId) {
    if (categoryId != null) {
      final perAisle = GroupPhotoCategoryLayouts.slotsFor(categoryId);
      if (perAisle != null) {
        return perAisle;
      }
    }
    return slots;
  }

  static Rect hitRect(({double x, double y, double height}) slot) {
    const design = designSize;
    final artH = slot.height * design.height;
    final footX = slot.x * design.width;
    final footY = slot.y * design.height;
    final w = artH * 0.95 * hitWidthScale;
    final h = artH * 1.05 * hitHeightScale;
    return Rect.fromLTWH(footX - w / 2, footY - h, w, h);
  }

  static Offset _bodyCenter(({double x, double y, double height}) slot) {
    const design = designSize;
    final artH = slot.height * design.height;
    final footX = slot.x * design.width;
    final footY = slot.y * design.height;
    return Offset(footX, footY - artH * 0.55);
  }

  /// Picks a slot in design coordinates.
  ///
  /// When [preferItemId] is set and its slot overlaps the tap (with [roster]), that
  /// slot wins — the kid tapped the object they heard. Otherwise front row wins
  /// overlaps (higher foot y), then nearest body center within [hitSlopRadius].
  static int? hitSlotIndex(
    Offset designLocal, {
    String? categoryId,
    List<String>? roster,
    String? preferItemId,
  }) {
    final layout = slotsFor(categoryId);
    final preferredIndex = _preferredIndex(roster, preferItemId, layout.length);

    if (preferredIndex >= 0) {
      final sought = layout[preferredIndex];
      if (hitRect(sought).contains(designLocal)) {
        return preferredIndex;
      }
      final soughtDist = (designLocal - _bodyCenter(sought)).distance;
      var nearestOther = double.infinity;
      for (var i = 0; i < layout.length; i++) {
        if (i == preferredIndex) {
          continue;
        }
        final d = (designLocal - _bodyCenter(layout[i])).distance;
        if (d < nearestOther) {
          nearestOther = d;
        }
      }
      if (soughtDist <= nearestOther && soughtDist < hitSlopRadius * 1.35) {
        return preferredIndex;
      }
    }

    final containing = <int>[];
    for (var i = 0; i < layout.length; i++) {
      if (hitRect(layout[i]).contains(designLocal)) {
        containing.add(i);
      }
    }
    if (containing.isNotEmpty) {
      if (preferredIndex >= 0 && containing.contains(preferredIndex)) {
        return preferredIndex;
      }
      var match = containing.first;
      var bestFootY = layout[match].y * designSize.height;
      for (final i in containing) {
        final footY = layout[i].y * designSize.height;
        if (footY > bestFootY) {
          bestFootY = footY;
          match = i;
        }
      }
      return match;
    }

    if (preferredIndex >= 0) {
      final d = (designLocal - _bodyCenter(layout[preferredIndex])).distance;
      if (d < hitSlopRadius * 1.2) {
        return preferredIndex;
      }
    }

    var nearest = -1;
    var bestDist = hitSlopRadius;
    for (var i = 0; i < layout.length; i++) {
      final d = (designLocal - _bodyCenter(layout[i])).distance;
      if (d < bestDist) {
        bestDist = d;
        nearest = i;
      }
    }
    return nearest >= 0 ? nearest : null;
  }

  static int _preferredIndex(
    List<String>? roster,
    String? preferItemId,
    int slotCount,
  ) {
    if (roster == null || preferItemId == null || preferItemId.isEmpty) {
      return -1;
    }
    final i = roster.indexOf(preferItemId);
    return i >= 0 && i < slotCount ? i : -1;
  }
}
