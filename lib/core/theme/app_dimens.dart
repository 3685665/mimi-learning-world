import 'package:flutter/widgets.dart';

/// Spacing, radius, and touch-size tokens shared by every screen.
///
/// The app is used by two-to-five-year-olds in landscape, so the numbers lean
/// large: nothing a child is meant to tap should be smaller than [tapMin], and
/// the primary picture buttons aim for [tapComfort] or bigger.
abstract final class AppDimens {
  // Spacing scale (4-point grid).
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;

  /// Outer inset of a screen's safe content on phones / tablets.
  static EdgeInsets screenInset({required bool compact}) =>
      EdgeInsets.fromLTRB(md, compact ? xs : sm, md, compact ? sm : md);

  // Corner radii.
  static const radiusSm = 14.0;
  static const radiusMd = 22.0;
  static const radiusLg = 28.0;
  static const radiusXl = 36.0;
  static const radiusPill = 999.0;

  // Touch targets.
  /// Absolute floor for anything tappable.
  static const tapMin = 56.0;

  /// What the main picture buttons aim for.
  static const tapComfort = 72.0;

  /// Round chrome buttons (back, settings, sound) on short / tall screens.
  static double chromeButton({required bool compact}) => compact ? 50 : 58;

  /// A screen is "compact" when its safe height cannot hold two rows of
  /// comfortable cards plus a header — in practice every phone in landscape.
  static bool isCompactHeight(double height) => height < 440;
}
