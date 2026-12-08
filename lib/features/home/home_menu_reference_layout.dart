import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Storybook lettering for the meadow menu (Fredoka + warm umber, soft glow).
abstract final class HomeMenuTypography {
  static const family = 'Fredoka';

  /// Same soft cream wash as the bottom dock labels.
  static const menuWash = Color(0xFFFFF6EE);
  static const menuWashOpacity = 0.96;

  static const ink = Color(0xFF6A503C);
  static const inkMuted = Color(0xFF7A6048);

  static const paintedShadow = <Shadow>[
    Shadow(
      color: Color(0x88FFFCF6),
      blurRadius: 5,
      offset: Offset(0, 1),
    ),
    Shadow(
      color: Color(0x22453228),
      blurRadius: 0,
      offset: Offset(0, 0.5),
    ),
  ];

  static String _font(String? fromTheme) => fromTheme ?? family;

  /// Lettering on the blank wooden plank ([menu_lets_play_sign.png]).
  static TextStyle signBoardText(double boardHeight, {String? fontFamily}) {
    return TextStyle(
      fontFamily: _font(fontFamily),
      fontSize: boardHeight * 0.52,
      height: 1.0,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.08,
      color: const Color(0xFF745042),
      shadows: const [
        Shadow(
          color: Color(0x55FFFCF4),
          blurRadius: 3,
          offset: Offset(0, 1),
        ),
      ],
    );
  }

  static TextStyle categoryLabel(double pillHeight, {String? fontFamily}) {
    return categoryBandLabel(pillHeight * labelBandHeightFactor, fontFamily: fontFamily);
  }

  /// Matches [HomeMenuReferenceLayout.labelBandInPill] height fraction.
  static const labelBandHeightFactor = 0.13;

  /// Main-menu carousel titles — target size; pair with [FittedBox.scaleDown].
  static TextStyle homeMenuCategoryBandLabel(
    double bandHeight, {
    String? fontFamily,
  }) {
    return categoryBandLabel(bandHeight, fontFamily: fontFamily).copyWith(
      fontSize: bandHeight * 0.48,
      height: 0.98,
    );
  }

  /// Fixed-size titles under menu category art (no per-label FittedBox scaling).
  static TextStyle categoryBandLabel(double bandHeight, {String? fontFamily}) {
    return TextStyle(
      fontFamily: _font(fontFamily),
      fontSize: bandHeight * 0.68,
      height: 1.04,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.03,
      color: const Color(0xFF5C4036),
      shadows: const [
        Shadow(
          color: Color(0x55FFFCF4),
          blurRadius: 2,
          offset: Offset(0, 0.5),
        ),
      ],
    );
  }

  static TextStyle dockLabel(double slotHeight, {String? fontFamily}) {
    return dockBoardText(slotHeight * 0.26, fontFamily: fontFamily);
  }

  /// Labels on the wooden tray under each round dock icon.
  static TextStyle dockBoardText(double bandHeight, {String? fontFamily}) {
    return TextStyle(
      fontFamily: _font(fontFamily),
      fontSize: bandHeight * 0.62,
      height: 0.95,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.05,
      color: const Color(0xFF745042),
      shadows: const [
        Shadow(
          color: Color(0x66FFFCF4),
          blurRadius: 2,
          offset: Offset(0, 0.5),
        ),
      ],
    );
  }

  static TextStyle actionLabel(double fontSize, {String? fontFamily}) {
    return TextStyle(
      fontFamily: _font(fontFamily),
      fontSize: fontSize,
      height: 1.1,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.06,
      color: ink,
      shadows: paintedShadow,
    );
  }

  /// Plank band on [menu_lets_play_sign.png] — clear of side leaf art.
  static EdgeInsets signBoardPadding(double width, double height) {
    return EdgeInsets.fromLTRB(
      width * 0.18,
      height * 0.40,
      width * 0.18,
      height * 0.36,
    );
  }
}

/// Reference menu plate the UI is aligned to (1024×768 meadow with nine signs).
abstract final class HomeMenuReferenceLayout {
  static const artWidth = 1024.0;
  static const artHeight = 768.0;

  /// Immersive 3×3 grid on [menu_reference_backdrop.jpg] (open meadow, no baked plaques).
  static const pillRects = <Rect>[
    Rect.fromLTRB(0.028, 0.238, 0.318, 0.398),
    Rect.fromLTRB(0.342, 0.238, 0.658, 0.398),
    Rect.fromLTRB(0.682, 0.238, 0.972, 0.398),
    Rect.fromLTRB(0.028, 0.408, 0.318, 0.568),
    Rect.fromLTRB(0.342, 0.408, 0.658, 0.568),
    Rect.fromLTRB(0.682, 0.408, 0.972, 0.568),
    Rect.fromLTRB(0.028, 0.578, 0.318, 0.738),
    Rect.fromLTRB(0.342, 0.578, 0.658, 0.738),
    Rect.fromLTRB(0.682, 0.578, 0.972, 0.738),
  ];

  /// Mimi + fence (reference upper-left).
  static const mimiSpot = Rect.fromLTRB(0.018, 0.155, 0.248, 0.418);

  /// Speech bubble beside Mimi.
  static const bubbleSpot = Rect.fromLTRB(0.228, 0.108, 0.478, 0.248);

  /// Hanging “Let’s Play” sign — upper-right on the meadow plate.
  static const signSpot = Rect.fromLTRB(0.648, 0.0, 0.972, 0.255);

  static const signNudgeX = -0.028;

  /// Slight bleed so cards feel edge-to-edge on the meadow.
  static const pillSizeInset = -0.012;

  /// Soft storybook panels (not wooden plaque capsules).
  static const pillCornerRadiusFactor = 0.14;

  static String pillPlateAsset(String categoryId) =>
      'assets/clothes/images/ui/menu_pill_$categoryId.jpg';

  /// Home chip (top-right).
  static const homeSpot = Rect.fromLTRB(0.908, 0.048, 0.988, 0.168);

  /// Bottom-right dock cluster.
  static const dockSpot = Rect.fromLTRB(0.738, 0.848, 0.988, 0.978);

  /// Thin caption strip — illustration owns most of the card.
  static const labelBandInPill = Rect.fromLTRB(0.06, 0.84, 0.94, 0.97);

  /// Tighter title strip for the main-menu category grid.
  static const homeCategoryLabelBand = Rect.fromLTRB(0.04, 0.78, 0.96, 0.99);

  /// Focal point when the meadow plate is cropped to fill the screen.
  static const plateCoverAlignment = Alignment(0.5, 0.46);

  /// Shared insets for viewport-anchored main menu (carousel + dock).
  static double contentMarginH(Size screen) =>
      (screen.width * 0.042).clamp(14.0, 28.0);

  static double contentMarginTop(Size screen) =>
      (screen.height * 0.056).clamp(24.0, 52.0);

  static double carouselAboveDockGap(Size screen) =>
      (screen.height * 0.018).clamp(12.0, 22.0);

  static double dockTrailingInset(Size screen) =>
      (screen.width * 0.035).clamp(10.0, 22.0);

  /// Landscape and short viewports clip the painted dock off-screen when the
  /// plate is cover-fit — use screen-anchored chrome instead of [mapArtRect].
  static bool preferViewportAnchoredChrome(Size screen) {
    if (screen.width <= 0 || screen.height <= 0) return false;
    final aspect = screen.width / screen.height;
    if (aspect > 1.12) return true;
    final fit = plateFitWithAlignment(screen, plateCoverAlignment);
    final dock = mapArtRectFromFit(fit, dockSpot);
    final header = mapArtRectFromFit(
      fit,
      const Rect.fromLTRB(0, 0, 1, headerBandFracBottom),
    );
    final edge = contentMarginH(screen);
    final top = contentMarginTop(screen);
    final bounds = Rect.fromLTWH(
      edge,
      top,
      screen.width - edge * 2,
      screen.height - top - dockBottomInset(screen),
    );
    if (!bounds.contains(dock.topLeft) || !bounds.contains(dock.bottomRight)) {
      return true;
    }
    if (!bounds.contains(header.topLeft) ||
        !bounds.contains(header.bottomRight)) {
      return true;
    }
    return false;
  }

  static Rect mapArtRectFromFit(
    ({Offset origin, Size canvas}) fit,
    Rect frac,
  ) {
    final o = fit.origin;
    final c = fit.canvas;
    return Rect.fromLTRB(
      o.dx + frac.left * c.width,
      o.dy + frac.top * c.height,
      o.dx + frac.right * c.width,
      o.dy + frac.bottom * c.height,
    );
  }

  static const headerBandFracTop = 0.0;
  static const headerBandFracBottom = 0.42;

  static Rect _viewportHeaderBand(Size screen) {
    final h = (screen.height * 0.34).clamp(112.0, screen.height * 0.42);
    return Rect.fromLTWH(0, 0, screen.width, h);
  }

  /// Keeps stickers / today / grown-up off the physical screen edge.
  static double dockBottomInset(Size screen) =>
      (screen.height * 0.028).clamp(14.0, 36.0);

  static Rect _viewportDockArea(Size screen) {
    final bottom = dockBottomInset(screen);
    final trailing = dockTrailingInset(screen);
    final marginH = contentMarginH(screen);
    final h = (screen.height * 0.145).clamp(54.0, 92.0);
    final maxW = screen.width - marginH - trailing;
    final w = math.min(maxW, math.max(screen.width * 0.46, 196.0));
    return Rect.fromLTWH(
      screen.width - w - trailing,
      screen.height - h - bottom,
      w,
      h,
    );
  }

  /// Scales the 1024×768 plate with [BoxFit.cover] so the meadow fills the screen.
  static ({Offset origin, Size canvas}) plateFit(Size screen) {
    return plateFitWithAlignment(screen, plateCoverAlignmentFor(screen));
  }

  static ({Offset origin, Size canvas}) plateFitWithAlignment(
    Size screen,
    Alignment focal,
  ) {
    final scale = math.max(screen.width / artWidth, screen.height / artHeight);
    final w = artWidth * scale;
    final h = artHeight * scale;
    var ox = (screen.width - w) / 2;
    var oy = (screen.height - h) / 2;
    if (w > screen.width) {
      ox = -(w - screen.width) * (focal.x + 1) / 2;
    }
    if (h > screen.height) {
      oy = -(h - screen.height) * (focal.y + 1) / 2;
    }
    return (origin: Offset(ox, oy), canvas: Size(w, h));
  }

  /// Biases cover crop toward the dock on tall plates, keeps meadow centered on portrait.
  static Alignment plateCoverAlignmentFor(Size screen) {
    if (screen.width / screen.height > 1.12) {
      return const Alignment(0.5, 0.72);
    }
    final scale = math.max(screen.width / artWidth, screen.height / artHeight);
    final h = artHeight * scale;
    if (h <= screen.height + 0.5) {
      return plateCoverAlignment;
    }
    final tDock = ((dockSpot.bottom * h) - screen.height) / (h - screen.height);
    final t = tDock.clamp(0.0, 1.0);
    final focalY = t * 2 - 1;
    return Alignment(0.5, focalY);
  }

  static Rect mapArtRect(Size screen, Rect frac) {
    final fit = plateFit(screen);
    final o = fit.origin;
    final c = fit.canvas;
    return Rect.fromLTRB(
      o.dx + frac.left * c.width,
      o.dy + frac.top * c.height,
      o.dx + frac.right * c.width,
      o.dy + frac.bottom * c.height,
    );
  }

  static Rect plateRect(Size screen) {
    final fit = plateFit(screen);
    return fit.origin & fit.canvas;
  }

  static Rect signRect(Size screen) {
    final s = signSpot;
    return mapArtRect(
      screen,
      Rect.fromLTRB(
        s.left + signNudgeX,
        s.top,
        s.right + signNudgeX,
        s.bottom,
      ),
    );
  }

  static Rect pillRect(Size screen, int index) {
    final r = pillRects[index];
    final dx = r.width * pillSizeInset;
    final dy = r.height * pillSizeInset;
    return mapArtRect(
      screen,
      Rect.fromLTRB(r.left + dx, r.top + dy, r.right - dx, r.bottom - dy),
    );
  }

  /// Default slide size; [categorySlideMetrics] may use fewer on short viewports.
  static const categoriesPerSlide = 3;

  static const categoryLaneTop = 0.238;

  /// Visual width boost for main-menu category pills (lane is already full width).
  static const categoryCardWidthScale = 1.20;

  /// Tighter than [contentMarginH] so the carousel band uses more of the screen.
  static double categoryLaneEdgeInset(Size screen) =>
      math.max(4.0, contentMarginH(screen) * 0.42);

  static double categorySlideGapFor(Size screen) {
    final base = (screen.shortestSide * 0.018).clamp(10.0, 20.0);
    return (base / categoryCardWidthScale).clamp(6.0, 14.0);
  }

  /// Top chrome (Mimi, bubble, sign, home) mapped to the reference plate.
  static Rect headerBandRect(Size screen) {
    if (preferViewportAnchoredChrome(screen)) {
      return _viewportHeaderBand(screen);
    }
    return mapArtRect(
      screen,
      const Rect.fromLTRB(0, 0, 1, headerBandFracBottom),
    );
  }

  /// Painted wooden dock cluster — plate-mapped or viewport-anchored.
  static Rect dockAreaRect(Size screen, {bool viewportOnly = false}) {
    if (viewportOnly || preferViewportAnchoredChrome(screen)) {
      return _viewportDockArea(screen);
    }
    final gap = dockBottomInset(screen);
    final painted = mapArtRect(screen, dockSpot);
    return Rect.fromLTWH(
      painted.left,
      painted.top - gap,
      painted.width,
      painted.height,
    );
  }

  /// Category carousel sits above the dock; [minimalTopChrome] skips the Mimi/sign band.
  static Rect categorySlideLane(Size screen, {bool minimalTopChrome = false}) {
    final dock = dockAreaRect(screen, viewportOnly: minimalTopChrome);
    final top = minimalTopChrome
        ? contentMarginTop(screen)
        : () {
            final headerBottom = headerBandRect(screen).bottom;
            return math.max(
              headerBottom + screen.height * 0.004,
              preferViewportAnchoredChrome(screen)
                  ? headerBottom + 4
                  : mapArtRect(
                      screen,
                      const Rect.fromLTRB(0, 0, 1, categoryLaneTop),
                    ).bottom,
            );
          }();
    final pad = categoryLaneEdgeInset(screen);
    final bottom = dock.top - carouselAboveDockGap(screen);
    return Rect.fromLTRB(
      pad,
      top,
      screen.width - pad,
      math.max(top + 80, bottom),
    );
  }

  static int categoriesPerSlideFor(Size screen, Rect lane, Axis cardAxis) {
    final gap = categorySlideGapFor(screen);
    final maxPerSlide = categoriesPerSlide;
    if (cardAxis == Axis.vertical) {
      const minCardH = 96.0;
      final slots = ((lane.height + gap) / (minCardH + gap)).floor();
      return slots.clamp(1, maxPerSlide);
    }
    const minCardW = 120.0;
    final slots = ((lane.width + gap) / (minCardW + gap)).floor();
    return slots.clamp(1, maxPerSlide);
  }

  /// Horizontal [PageView] metrics — paged category carousel.
  static ({
    Rect lane,
    double viewportFraction,
    int pageCount,
    int categoriesPerSlide,
    double categorySlideGap,
    Axis cardAxis,
  }) categorySlideMetrics(
    Size screen, {
    required int categoryCount,
    bool minimalTopChrome = false,
  }) {
    final lane = categorySlideLane(screen, minimalTopChrome: minimalTopChrome);
    final gap = categorySlideGapFor(screen);
    final portrait = screen.height >= screen.width;
    // Match the reference 3×3 plate: three categories per row, read left-to-right.
    final horizontalFit =
        categoriesPerSlideFor(screen, lane, Axis.horizontal);
    final verticalFit = categoriesPerSlideFor(screen, lane, Axis.vertical);
    final Axis cardAxis;
    final int perSlide;
    if (horizontalFit >= categoriesPerSlide) {
      cardAxis = Axis.horizontal;
      perSlide = categoriesPerSlide;
    } else if (verticalFit >= categoriesPerSlide) {
      cardAxis = Axis.vertical;
      perSlide = categoriesPerSlide;
    } else {
      cardAxis = portrait ? Axis.vertical : Axis.horizontal;
      perSlide = cardAxis == Axis.horizontal ? horizontalFit : verticalFit;
    }
    final pageCount = (categoryCount / perSlide).ceil();
    // PageView lives inside [categorySlideLane] (not full screen); fraction is
    // relative to lane width so cards use the full carousel band.
    const pageWidthFraction = 1.0;
    final viewportFraction =
        (pageWidthFraction).clamp(0.92, 1.0);
    return (
      lane: lane,
      viewportFraction: viewportFraction,
      pageCount: pageCount,
      categoriesPerSlide: perSlide,
      categorySlideGap: gap,
      cardAxis: cardAxis,
    );
  }

  /// Three tap targets over the wooden dock painted on the plate.
  static List<Rect> dockButtonRects(Size screen, {bool viewportOnly = false}) {
    final dock = dockAreaRect(screen, viewportOnly: viewportOnly);
    final pad = dock.width * 0.04;
    final innerW = dock.width - pad * 2;
    final slot = innerW / 3;
    return [
      for (var i = 0; i < 3; i++)
        Rect.fromLTWH(
          dock.left + pad + slot * i,
          dock.top,
          slot,
          dock.height,
        ),
    ];
  }
}