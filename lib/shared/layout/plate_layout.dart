import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Cover/contain math for storybook plates (start cast, home meadow reference).
abstract final class PlateLayoutMath {
  static const visibleThreshold = 0.92;

  static ({Offset origin, Size canvas, double scale}) coverFit(
    Size screen,
    double artWidth,
    double artHeight,
    Alignment alignment,
  ) {
    final scale = math.max(
      screen.width / artWidth,
      screen.height / artHeight,
    );
    final w = artWidth * scale;
    final h = artHeight * scale;
    var ox = (screen.width - w) / 2;
    var oy = (screen.height - h) / 2;
    if (w > screen.width) {
      ox = -(w - screen.width) * (alignment.x + 1) / 2;
    }
    if (h > screen.height) {
      oy = -(h - screen.height) * (alignment.y + 1) / 2;
    }
    return (origin: Offset(ox, oy), canvas: Size(w, h), scale: scale);
  }

  static ({Offset origin, Size canvas, double scale}) containFit(
    Size screen,
    double artWidth,
    double artHeight,
  ) {
    final scale = math.min(
      screen.width / artWidth,
      screen.height / artHeight,
    );
    final w = artWidth * scale;
    final h = artHeight * scale;
    final ox = (screen.width - w) / 2;
    final oy = (screen.height - h) / 2;
    return (origin: Offset(ox, oy), canvas: Size(w, h), scale: scale);
  }

  static Rect mapFraction(
    ({Offset origin, Size canvas, double scale}) fit,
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

  static double visibleFraction(Size screen, Rect rect) {
    final ix = math.max(0.0, rect.left);
    final iy = math.max(0.0, rect.top);
    final ax = math.min(screen.width, rect.right);
    final ay = math.min(screen.height, rect.bottom);
    if (ax <= ix || ay <= iy) {
      return 0;
    }
    final inter = (ax - ix) * (ay - iy);
    final area = rect.width * rect.height;
    if (area <= 0) {
      return 0;
    }
    return inter / area;
  }

  /// Landscape phones keep the bottom band (dock / START pill) on screen.
  static Alignment landscapeCoverAlignment = Alignment.bottomCenter;

  static ({Offset origin, Size canvas, double scale, bool letterboxed})
      resolve(
    Size screen,
    double artWidth,
    double artHeight, {
    required Alignment portraitCoverAlignment,
    required Rect anchor,
  }) {
    final landscape = screen.width > screen.height * 1.12;
    final coverAlignment = landscape
        ? landscapeCoverAlignment
        : portraitCoverAlignment;
    var fit = coverFit(
      screen,
      artWidth,
      artHeight,
      coverAlignment,
    );
    var anchorRect = mapFraction(fit, anchor);
    if (visibleFraction(screen, anchorRect) >= visibleThreshold) {
      return (
        origin: fit.origin,
        canvas: fit.canvas,
        scale: fit.scale,
        letterboxed: false,
      );
    }
    fit = containFit(screen, artWidth, artHeight);
    anchorRect = mapFraction(fit, anchor);
    if (visibleFraction(screen, anchorRect) >= visibleThreshold) {
      return (
        origin: fit.origin,
        canvas: fit.canvas,
        scale: fit.scale,
        letterboxed: true,
      );
    }
    return (
      origin: fit.origin,
      canvas: fit.canvas,
      scale: fit.scale,
      letterboxed: true,
    );
  }
}
