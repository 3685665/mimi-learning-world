import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Curvature preset for the hanging “Let’s play” plank (between branch art).
enum HomeMenuArcProfile {
  sign(
    edgeInsetFactor: 0.21,
    archRiseFactor: 0.48,
    baselineFactor: 0.82,
    maxGlyphBottomFactor: 0.96,
  );

  const HomeMenuArcProfile({
    required this.edgeInsetFactor,
    required this.archRiseFactor,
    required this.baselineFactor,
    required this.maxGlyphBottomFactor,
  });

  /// Horizontal inset — keeps copy inside the painted branches.
  final double edgeInsetFactor;

  /// How high the middle letter sits above the side letters (∩, not ∪).
  final double archRiseFactor;

  /// Baseline height within the text band (fraction of band height).
  final double baselineFactor;

  /// Glyphs must not extend below this fraction of the band (avoids the heart).
  final double maxGlyphBottomFactor;
}

/// Storybook lettering along a gentle ∩-curve on the wooden sign plank.
class HomeMenuArcText extends StatelessWidget {
  const HomeMenuArcText({
    super.key,
    required this.text,
    required this.baseStyle,
    this.profile = HomeMenuArcProfile.sign,
  });

  final String text;
  final TextStyle baseStyle;
  final HomeMenuArcProfile profile;

  @override
  Widget build(BuildContext context) {
    final line = text.replaceAll('\n', ' ').trim();
    if (line.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        if (size.width <= 1 || size.height <= 1) return const SizedBox.shrink();

        final layout = _HomeMenuArcTextLayout.compute(
          text: line,
          size: size,
          baseStyle: baseStyle,
          profile: profile,
          textDirection: Directionality.of(context),
        );
        if (layout == null) return const SizedBox.shrink();

        return SizedBox(
          width: size.width,
          height: size.height,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              for (final g in layout.glyphs)
                Positioned(
                  left: g.offset.dx,
                  top: g.offset.dy,
                  child: Transform.rotate(
                    angle: g.rotation,
                    alignment: g.rotateAlignment,
                    child: Text(
                      g.character,
                      style: layout.style,
                      textHeightBehavior: const TextHeightBehavior(
                        applyHeightToFirstAscent: false,
                        applyHeightToLastDescent: false,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _ArcGlyph {
  const _ArcGlyph({
    required this.character,
    required this.offset,
    required this.rotation,
    required this.rotateAlignment,
  });

  final String character;
  final Offset offset;
  final double rotation;
  final Alignment rotateAlignment;
}

class _HomeMenuArcTextLayout {
  const _HomeMenuArcTextLayout({
    required this.style,
    required this.glyphs,
  });

  final TextStyle style;
  final List<_ArcGlyph> glyphs;

  static _HomeMenuArcTextLayout? compute({
    required String text,
    required Size size,
    required TextStyle baseStyle,
    required HomeMenuArcProfile profile,
    required TextDirection textDirection,
  }) {
    final chars = text.characters.toList();
    if (chars.isEmpty) return null;

    var fontSize = baseStyle.fontSize ?? 16;
    final minSize = fontSize * 0.45;
    final maxBottom = size.height * profile.maxGlyphBottomFactor;

    while (fontSize >= minSize) {
      final style = baseStyle.copyWith(fontSize: fontSize);
      final widths = <double>[];
      var totalWidth = 0.0;
      var maxCharHeight = 0.0;

      for (final ch in chars) {
        final painter = TextPainter(
          text: TextSpan(text: ch, style: style),
          textDirection: textDirection,
        )..layout();
        final w = painter.width + (style.letterSpacing ?? 0);
        widths.add(w);
        totalWidth += w;
        maxCharHeight = math.max(maxCharHeight, painter.height);
      }

      final inset = size.width * profile.edgeInsetFactor;
      final chord = size.width - inset * 2;
      if (chord <= 8) return null;

      final yBase = size.height * profile.baselineFactor;
      final rise = size.height * profile.archRiseFactor;

      // ∩ arc: sides on baseline, center lifted — stays on plank above the heart.
      final path = Path()
        ..moveTo(inset, yBase)
        ..quadraticBezierTo(size.width / 2, yBase - rise, size.width - inset, yBase);

      final metric = path.computeMetrics().first;
      final pathLen = metric.length;
      if (totalWidth > pathLen * 0.96) {
        fontSize *= 0.92;
        continue;
      }

      var offset = (pathLen - totalWidth) / 2;
      final glyphs = <_ArcGlyph>[];
      var fits = true;

      for (var i = 0; i < chars.length; i++) {
        final w = widths[i];
        final tangent = metric.getTangentForOffset(
          (offset + w / 2).clamp(0.0, pathLen),
        );
        if (tangent == null) {
          fits = false;
          break;
        }

        final painter = TextPainter(
          text: TextSpan(text: chars[i], style: style),
          textDirection: textDirection,
        )..layout();

        final pos = tangent.position;
        final left = pos.dx - painter.width / 2;
        final top = pos.dy - painter.height * 0.92;
        final bottom = top + painter.height;

        if (top < -maxCharHeight * 0.12 || bottom > maxBottom) {
          fits = false;
          break;
        }

        glyphs.add(
          _ArcGlyph(
            character: chars[i],
            offset: Offset(left, top),
            rotation: tangent.angle,
            rotateAlignment: Alignment.bottomCenter,
          ),
        );
        offset += w;
      }

      if (fits && glyphs.length == chars.length) {
        return _HomeMenuArcTextLayout(style: style, glyphs: glyphs);
      }
      fontSize *= 0.92;
    }
    return null;
  }
}
