import 'dart:math' as math;
import 'dart:ui';

/// Full-screen aisle hub: scenic bands + horizontal game carousel on the midline.
abstract final class HomeHubReferenceLayout {
  static const edgePad = 6.0;
  static const slideGap = 6.0;

  /// Top/bottom scenic bands (matches [MarketSceneBackdrop] category play field).
  static const topSceneryBand = 0.30;
  static const bottomSceneryBand = 0.16;

  /// Top inset before the game carousel lane.
  static const carouselTop = 0.04;
  /// Nudge carousel lane slightly below vertical center.
  static const slideVerticalNudge = 0.014;

  /// Middle band — horizontal game carousel on the midline.
  static Rect slideRegion(Size screen) {
    final top = screen.height * carouselTop;
    final bottom = screen.height * (1 - bottomSceneryBand + 0.02);
    return Rect.fromLTWH(
      0,
      top,
      screen.width,
      bottom - top,
    );
  }

  /// Square tile and [PageView.viewportFraction] for the midline carousel.
  static ({double side, double viewportFraction, double laneTop}) slideMetrics(
    Size screen,
  ) {
    final region = slideRegion(screen);
    final maxSide = math.min(
      region.height,
      region.width - 2 * edgePad,
    );
    final side = maxSide * 0.72;
    // Match page width to tile + gap so slides are not padded with empty sides.
    final viewportFraction =
        ((side + slideGap) / screen.width).clamp(0.52, 0.98);
    final laneTop = region.top +
        (region.height - side) / 2 +
        screen.height * slideVerticalNudge;
    return (side: side, viewportFraction: viewportFraction, laneTop: laneTop);
  }

  static Rect backButtonRect(Size screen) {
    return Rect.fromLTWH(
      screen.width * 0.014,
      screen.height * 0.028,
      screen.width * 0.11,
      screen.height * 0.11,
    );
  }
}
