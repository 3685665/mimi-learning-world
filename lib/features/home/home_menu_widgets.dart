import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/play_typography.dart';
import '../../domain/models/mimi_mood.dart';
import '../../shared/widgets/home_atmosphere.dart'
    show SweetBob, SweetPopIn, SweetTap;
import '../../shared/widgets/mimi_bunny.dart';
import '../world/data/world_backgrounds.dart';
import '../world/data/world_catalog.dart';
import 'home_menu_arc_text.dart';
import 'home_menu_reference_layout.dart';

/// Rosy sticker book, sunny “today”, soft grown-up lavender — footer dock only.
const homeDockAccents = <Color>[
  Color(0xFFF4B4C4),
  Color(0xFFF2D56B),
  Color(0xFFC4B4E8),
];

/// Pastel wash for a Learning World category card.
Color homeMenuTintFor(String categoryId) {
  return WorldCatalog.maybeCategoryById(categoryId)?.themeColor ??
      AppColors.cream;
}

/// Main-menu cards that keep the original Learning World category webp art.
const _legacyHomeMenuCategoryArt = <String>{
  'animals',
  'food',
  'clothes',
  'alphabet',
  'numbers',
  'shopping',
};

/// Asset fallbacks for a category card illustration (first match wins).
List<String> homeMenuIllustrationPaths(String categoryId) {
  if (_legacyHomeMenuCategoryArt.contains(categoryId)) {
    return [WorldCatalog.categoryIconAsset(categoryId)];
  }
  return [
    WorldBackgrounds.categoryMenuSceneAsset(categoryId),
    WorldBackgrounds.categoryAsset(categoryId),
    WorldCatalog.categoryIconAsset(categoryId),
  ];
}

/// Activity watercolor icons for the game carousel.
String homeMenuActivityIllustrationAsset(String sceneId) =>
    'assets/clothes/images/ui/menu_activity_$sceneId.webp';

/// Small back control for the aisle hub (no full header band).
class HomeMenuHubBackButton extends StatelessWidget {
  const HomeMenuHubBackButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: MaterialLocalizations.of(context).backButtonTooltip,
      child: Material(
        color: const Color(0xFFFFF6EE).withValues(alpha: 0.92),
        elevation: 1,
        shadowColor: const Color(0x33000000),
        shape: const CircleBorder(),
        child: InkWell(
          key: const Key('hub-back'),
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: const Padding(
            padding: EdgeInsets.all(10),
            child: Icon(
              Icons.arrow_back_rounded,
              color: Color(0xFF6A4538),
              size: 26,
            ),
          ),
        ),
      ),
    );
  }
}

/// Centered “Let’s play” sign only (habitat menu — no mascot / home / bubble).
class HomeMenuSignStrip extends StatelessWidget {
  const HomeMenuSignStrip({
    super.key,
    required this.text,
    required this.compact,
    this.hubReference = false,
  });

  final String text;
  final bool compact;
  final bool hubReference;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const signAspect = 303 / 154;
        var signW = constraints.maxWidth *
            (hubReference ? 1.0 : (compact ? 0.44 : 0.50));
        var signH = signW / signAspect;
        final cap = constraints.maxHeight * (hubReference ? 1.0 : 0.78);
        if (hubReference) {
          return _MenuSign(
            text: text,
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            plateAligned: true,
          );
        }
        if (signH > cap) {
          signH = cap;
          signW = signH * signAspect;
        }
        return Center(
          child: _MenuSign(text: text, width: signW, height: signH),
        );
      },
    );
  }
}

/// Mimi, her cloud, and the hanging wooden sign across the top of the menu.
class HomeMenuHeader extends StatelessWidget {
  const HomeMenuHeader({
    super.key,
    required this.motion,
    required this.compact,
    required this.speech,
    required this.sign,
    required this.mood,
    required this.onMimiTap,
    this.onHome,
    this.homeTooltip = 'Home',
    this.leadingIcon = Icons.home_rounded,
    this.leadingKey,
  });

  final AppMotion motion;
  final bool compact;
  final String speech;
  final String sign;
  final MimiMood mood;
  final VoidCallback onMimiTap;
  final VoidCallback? onHome;
  final String homeTooltip;
  final IconData leadingIcon;
  final Key? leadingKey;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bunnyH = constraints.maxHeight * 0.92;
        // Reference plate: hanging sign 303×154 including ropes.
        const signAspect = 303 / 154;
        var signW = constraints.maxWidth * 0.34;
        var signH = signW / signAspect;
        final signCap = constraints.maxHeight * 0.72;
        if (signH > signCap) {
          signH = signCap;
          signW = signH * signAspect;
        }
        final edgeGap = constraints.maxWidth * 0.022;
        final bunnyW = bunnyH * (120 / 188);
        var bubbleW = constraints.maxWidth * 0.24;
        final room = constraints.maxWidth - signW - edgeGap * 2 - bunnyW;
        if (bubbleW > room && room > 48) bubbleW = room;
        const bubbleAspect = 152 / 93;
        final bubbleH = bubbleW / bubbleAspect;
        final homeSize = (constraints.maxHeight * 0.34).clamp(36.0, 52.0);
        final rtl = Directionality.of(context) == TextDirection.rtl;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Align(
              alignment: AlignmentDirectional.topCenter,
              child: _MenuSign(
                text: sign,
                width: signW,
                height: signH,
              ),
            ),
            if (onHome != null)
              Align(
                alignment: AlignmentDirectional.topEnd,
                child: Padding(
                  padding: EdgeInsetsDirectional.only(
                    end: edgeGap,
                    top: signH * 0.06,
                  ),
                  child: _MenuHomeButton(
                    key: leadingKey ?? const Key('menu-home'),
                    motion: motion,
                    tooltip: homeTooltip,
                    size: homeSize,
                    icon: leadingIcon,
                    onTap: onHome!,
                  ),
                ),
              ),
            Align(
              alignment: AlignmentDirectional.bottomStart,
              child: Semantics(
                button: true,
                label: speech,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onMimiTap,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: bunnyW * 1.05,
                        height: bunnyH,
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.bottomCenter,
                          children: [
                            SweetBob(
                              motion: motion,
                              amplitude: compact ? 2 : 3,
                              wobble: 0.01,
                              child: Image.asset(
                                'assets/clothes/images/ui/menu_bunny.webp',
                                height: bunnyH * 0.94,
                                fit: BoxFit.contain,
                                alignment: Alignment.bottomCenter,
                                filterQuality: FilterQuality.high,
                                errorBuilder: (_, _, _) => MimiBunny(
                                  mood: mood,
                                  motion: motion,
                                  size: bunnyH * 0.94,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: bunnyH * 0.015),
                      Padding(
                        padding: EdgeInsets.only(bottom: bunnyH * 0.06),
                        child: _MenuBubble(
                          text: speech,
                          width: bubbleW,
                          height: bubbleH,
                          flipTail: rtl,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// The reference cloud and sign, with the locale's own words on top.
class _MenuBubble extends StatelessWidget {
  const _MenuBubble({
    required this.text,
    required this.width,
    required this.height,
    required this.flipTail,
  });

  final String text;
  final double width;
  final double height;
  final bool flipTail;

  @override
  Widget build(BuildContext context) {
    Widget art = Image.asset(
      'assets/clothes/images/ui/menu_speech_bubble.webp',
      fit: BoxFit.fill,
      filterQuality: FilterQuality.high,
      errorBuilder: (_, _, _) => CustomPaint(
        painter: _SpeechBubblePainter(flipTail: flipTail),
      ),
    );
    if (flipTail) {
      art = Transform(
        alignment: Alignment.center,
        transform: Matrix4.diagonal3Values(-1, 1, 1),
        child: art,
      );
    }
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          art,
          Padding(
            padding: EdgeInsets.fromLTRB(
              width * (flipTail ? 0.12 : 0.14),
              height * 0.10,
              width * (flipTail ? 0.14 : 0.12),
              height * 0.22,
            ),
            child: ExcludeSemantics(
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    _twoLines(text),
                    textAlign: TextAlign.center,
                    style: context.playType.prompt.copyWith(
                      fontSize: height * 0.32,
                      height: 1.05,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF5C4036),
                      shadows: const [],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuHomeButton extends StatelessWidget {
  const _MenuHomeButton({
    super.key,
    required this.motion,
    required this.tooltip,
    required this.size,
    required this.icon,
    required this.onTap,
  });

  final AppMotion motion;
  final String tooltip;
  final double size;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: tooltip,
      child: SweetTap(
        motion: motion,
        depth: 0.08,
        onTap: onTap,
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: size,
            height: size,
            child: CustomPaint(
              painter: const _WoodDiscPainter(),
              child: icon == Icons.home_rounded
                  ? const CustomPaint(painter: _HouseIconPainter())
                  : Icon(
                      icon,
                      size: size * 0.48,
                      color: const Color(0xFF7A5238),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuSign extends StatelessWidget {
  const _MenuSign({
    required this.text,
    required this.width,
    required this.height,
    this.plateAligned = false,
  });

  final String text;
  final double width;
  final double height;
  final bool plateAligned;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: text,
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/clothes/images/ui/menu_lets_play_sign.webp',
              fit: plateAligned ? BoxFit.contain : BoxFit.contain,
              alignment: plateAligned ? Alignment.topRight : Alignment.topCenter,
              filterQuality: FilterQuality.high,
              errorBuilder: (_, _, _) => CustomPaint(
                size: Size(width, height),
                painter: const _HangingSignPainter(),
              ),
            ),
            Positioned.fill(
              child: Builder(
                builder: (context) {
                  final pad = HomeMenuTypography.signBoardPadding(width, height);
                  final boardH = height - pad.top - pad.bottom;
                  final family = Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.fontFamily ??
                      HomeMenuTypography.family;
                  return Padding(
                    padding: pad,
                    child: ExcludeSemantics(
                      child: HomeMenuArcText(
                        text: text,
                        profile: HomeMenuArcProfile.sign,
                        baseStyle: HomeMenuTypography.signBoardText(
                          boardH,
                          fontFamily: family,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Splits a phrase near the middle so it sits on two lines, like the reference.
String _twoLines(String text) {
  final trimmed = text.trim();
  if (trimmed.contains('\n') || !trimmed.contains(' ')) return trimmed;
  if (trimmed.length < 12) return trimmed;
  final mid = trimmed.length ~/ 2;
  var best = -1;
  var bestDist = trimmed.length;
  for (var i = 0; i < trimmed.length; i++) {
    if (trimmed[i] != ' ') continue;
    final dist = (i - mid).abs();
    if (dist < bestDist) {
      best = i;
      bestDist = dist;
    }
  }
  if (best <= 0 || best >= trimmed.length - 1) return trimmed;
  return '${trimmed.substring(0, best)}\n${trimmed.substring(best + 1)}';
}

/// One aisle card: watercolor paper, a still life, a word, three stars.
class HomeAisleCard extends StatelessWidget {
  const HomeAisleCard({
    super.key,
    required this.motion,
    required this.index,
    required this.categoryId,
    required this.label,
    required this.stars,
    required this.dimmed,
    required this.onTap,
    this.badge,
    this.referenceAligned = false,
  });

  final AppMotion motion;
  final int index;
  final String categoryId;
  final String label;
  final int stars;
  final bool dimmed;
  final VoidCallback onTap;
  final Widget? badge;
  final bool referenceAligned;

  @override
  Widget build(BuildContext context) {
    return HomeMenuActivityCard(
      motion: motion,
      index: index,
      tint: homeMenuTintFor(categoryId),
      label: label,
      art: _StillLife(
        categoryId: categoryId,
        fit: referenceAligned ? BoxFit.cover : BoxFit.contain,
      ),
      artScale: referenceAligned ? 1.1 : 1.18,
      onTap: onTap,
      stars: stars,
      dimmed: dimmed,
      badge: badge,
      semanticsKey: Key('aisle-$categoryId'),
      referenceAligned: referenceAligned,
      categoryId: categoryId,
    );
  }
}

/// Watercolor pill used by habitat cards and the aisle-hub activity grid.
class HomeMenuActivityCard extends StatelessWidget {
  const HomeMenuActivityCard({
    super.key,
    required this.motion,
    required this.index,
    required this.tint,
    required this.label,
    required this.art,
    required this.onTap,
    this.stars = 0,
    this.dimmed = false,
    this.badge,
    this.semanticsKey,
    this.emphasized = false,
    this.artScale = 1,
    this.referenceAligned = false,
    this.categoryId,
  });

  final AppMotion motion;
  final int index;
  final Color tint;
  final String label;
  final Widget art;
  final VoidCallback onTap;
  final int stars;
  final bool dimmed;
  final Widget? badge;
  final Key? semanticsKey;
  final bool emphasized;
  final double artScale;
  final bool referenceAligned;
  final String? categoryId;

  @override
  Widget build(BuildContext context) {
    const labelColor = Color(0xFF5C4036);
    final fontFamily =
        Theme.of(context).textTheme.titleLarge?.fontFamily ?? 'Fredoka';
    return Semantics(
      key: semanticsKey,
      button: true,
      label: label,
      child: SweetPopIn(
        motion: motion,
        delay: Duration(milliseconds: 30 * (index % 9)),
        beginScale: 0.94,
        child: SweetTap(
          motion: motion,
          depth: 0.05,
          onTap: onTap,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 240),
            opacity: dimmed ? 0.55 : 1,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compact =
                    emphasized ? false : constraints.maxHeight < 100;
                final labelStyle = (compact
                        ? context.playType.navTabCompact
                        : context.playType.itemLabel)
                    .copyWith(
                      color: labelColor,
                      fontSize: emphasized ? 20 : (compact ? 13 : 18),
                      height: 1.05,
                      fontWeight: FontWeight.w800,
                      shadows: const [],
                    );
                final labelText = FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.center,
                  child: Text(
                    label,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    style: labelStyle,
                  ),
                );
                final band = referenceAligned
                    ? HomeMenuReferenceLayout.homeCategoryLabelBand
                    : HomeMenuReferenceLayout.labelBandInPill;
                final pillContent = referenceAligned
                    ? _ReferencePillOverlay(
                        art: art,
                        artScale: artScale,
                        label: label,
                        labelBand: band,
                        fontFamily: fontFamily,
                        tightLabelGap: true,
                      )
                    : emphasized
                        ? _HubRingFill(
                            tint: tint,
                            art: art,
                            label: labelText,
                          )
                        : Padding(
                            padding: EdgeInsets.fromLTRB(
                              constraints.maxWidth * 0.03,
                              constraints.maxHeight * 0.03,
                              constraints.maxWidth * 0.03,
                              constraints.maxHeight * 0.04,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: ClipRect(
                                    child: Transform.scale(
                                      scale: artScale,
                                      alignment: const Alignment(0, -0.08),
                                      child: art,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: constraints.maxHeight * 0.21,
                                  child: Center(child: labelText),
                                ),
                              ],
                            ),
                          );
                final radius =
                    constraints.maxHeight *
                    HomeMenuReferenceLayout.pillCornerRadiusFactor;
                final platePill = referenceAligned
                    ? Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(radius),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.ink.withValues(alpha: 0.14),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(radius),
                          child: CustomPaint(
                            painter: _ImmersiveCategoryPanelPainter(tint: tint),
                            child: pillContent,
                          ),
                        ),
                      )
                    : CustomPaint(
                        painter: _CategoryPanelFramePainter(
                          tint: tint,
                          variant: index,
                        ),
                        child: ClipPath(
                          clipper: _CategoryPillClipper(variant: index),
                          child: CustomPaint(
                            painter: _WatercolorPanelPainter(
                              tint: tint,
                              variant: index,
                            ),
                            child: pillContent,
                          ),
                        ),
                      );
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(child: platePill),
                    if (badge != null)
                      PositionedDirectional(start: -2, top: -2, child: badge!),
                    if (stars > 0)
                      PositionedDirectional(
                        end: 6,
                        bottom: 2,
                        child: _GoldStars(
                          filled: stars,
                          size: (constraints.maxHeight * 0.11).clamp(8, 14),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Illustration + localized title on the paper pill slots in the backdrop.
class _ReferencePillOverlay extends StatelessWidget {
  const _ReferencePillOverlay({
    required this.art,
    required this.artScale,
    required this.label,
    required this.labelBand,
    required this.fontFamily,
    this.tightLabelGap = false,
  });

  final Widget art;
  final double artScale;
  final String label;
  final Rect labelBand;
  final String fontFamily;
  final bool tightLabelGap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        final bandH = h * (labelBand.bottom - labelBand.top);
        final artInsetTop = tightLabelGap ? 0 : 0.01;
        final artInsetSide = tightLabelGap ? 0 : 0.01;
        final artBottom = h * (1 - labelBand.top + (tightLabelGap ? 0 : 0.02));
        final washTop = h * (labelBand.top - (tightLabelGap ? 0.028 : 0.06));
        return Stack(
          fit: StackFit.expand,
          children: [
            Positioned(
              left: w * artInsetSide,
              top: h * artInsetTop,
              right: w * artInsetSide,
              bottom: artBottom,
              child: tightLabelGap
                  ? ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(
                          h * HomeMenuReferenceLayout.pillCornerRadiusFactor * 0.35,
                        ),
                      ),
                      child: Transform.scale(
                        scale: artScale,
                        alignment: Alignment.center,
                        child: art,
                      ),
                    )
                  : ClipRect(
                      child: Transform.scale(
                        scale: artScale,
                        alignment: const Alignment(0, 1),
                        child: art,
                      ),
                    ),
            ),
            if (!tightLabelGap)
              Positioned(
                left: 0,
                right: 0,
                top: washTop,
                bottom: 0,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          HomeMenuTypography.menuWash.withValues(alpha: 0),
                          HomeMenuTypography.menuWash.withValues(
                            alpha: HomeMenuTypography.menuWashOpacity,
                          ),
                        ],
                        stops: const [0, 0.55],
                      ),
                    ),
                  ),
                ),
              ),
            Positioned(
              left: 0,
              right: 0,
              top: h * labelBand.top,
              bottom: h * (1 - labelBand.bottom),
              child: ClipRect(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: w * (tightLabelGap ? 0.065 : 0.06),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.center,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: w * (tightLabelGap ? 0.86 : 0.84),
                        maxHeight: bandH,
                      ),
                      child: Text(
                        tightLabelGap ? _twoLines(label) : label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: tightLabelGap
                            ? HomeMenuTypography.homeMenuCategoryBandLabel(
                                bandH,
                                fontFamily: fontFamily,
                              )
                            : HomeMenuTypography.categoryBandLabel(
                                bandH,
                                fontFamily: fontFamily,
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Light frosted panel behind legacy watercolor category cutouts.
class _ImmersiveCategoryPanelPainter extends CustomPainter {
  const _ImmersiveCategoryPanelPainter({required this.tint});

  final Color tint;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final r = size.shortestSide * HomeMenuReferenceLayout.pillCornerRadiusFactor;
    final panel = RRect.fromRectAndRadius(rect, Radius.circular(r));
    final wash = Color.lerp(tint, const Color(0xFFFFFBF6), 0.62)!;
    canvas.drawRRect(
      panel,
      Paint()..color = wash.withValues(alpha: HomeMenuTypography.menuWashOpacity),
    );
    canvas.drawRRect(
      panel,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(wash, Colors.white, 0.35)!.withValues(alpha: 0.98),
            wash.withValues(alpha: 0.94),
          ],
        ).createShader(rect),
    );
    canvas.drawRRect(
      panel,
      Paint()
        ..color = const Color(0xFF8A6848).withValues(alpha: 0.28)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
    canvas.drawRRect(
      panel.deflate(1.2),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(covariant _ImmersiveCategoryPanelPainter oldDelegate) =>
      oldDelegate.tint != tint;
}

/// Hub carousel: illustration sits inset inside the ring; label on a wash.
class _HubRingFill extends StatelessWidget {
  const _HubRingFill({
    required this.tint,
    required this.art,
    required this.label,
  });

  final Color tint;
  final Widget art;
  final Widget label;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wash = Color.lerp(tint, const Color(0xFFF8EEDC), 0.42)!;
        return Stack(
          fit: StackFit.expand,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                constraints.maxWidth * 0.04,
                constraints.maxHeight * 0.03,
                constraints.maxWidth * 0.04,
                constraints.maxHeight * 0.22,
              ),
              child: Transform.scale(
                scale: 1.14,
                child: art,
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: constraints.maxHeight * 0.36,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        wash.withValues(alpha: 0),
                        wash.withValues(alpha: 0.92),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: constraints.maxWidth * 0.12,
              right: constraints.maxWidth * 0.12,
              bottom: constraints.maxHeight * 0.10,
              height: constraints.maxHeight * 0.18,
              child: Center(child: label),
            ),
          ],
        );
      },
    );
  }
}

class _StillLife extends StatelessWidget {
  const _StillLife({
    required this.categoryId,
    this.fit = BoxFit.contain,
  });

  final String categoryId;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return HomeMenuCardIllustration(
      fit: fit,
      paths: homeMenuIllustrationPaths(categoryId),
    );
  }
}

/// Fills the card art slot; illustration scales to the largest [BoxFit.contain].
class HomeMenuCardIllustration extends StatelessWidget {
  const HomeMenuCardIllustration({
    super.key,
    required this.paths,
    this.fit = BoxFit.contain,
  });

  final List<String> paths;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    if (paths.isEmpty) {
      return const SizedBox.shrink();
    }
    return SizedBox.expand(
      child: _MenuCardIllustrationImage(paths: paths, index: 0, fit: fit),
    );
  }
}

class _MenuCardIllustrationImage extends StatelessWidget {
  const _MenuCardIllustrationImage({
    required this.paths,
    required this.index,
    this.fit = BoxFit.contain,
  });

  final List<String> paths;
  final int index;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    if (index >= paths.length) {
      return const SizedBox.shrink();
    }
    return Image.asset(
      paths[index],
      fit: fit,
      alignment: Alignment.center,
      filterQuality: FilterQuality.high,
      errorBuilder: (_, _, _) => _MenuCardIllustrationImage(
        paths: paths,
        index: index + 1,
        fit: fit,
      ),
    );
  }
}

class _GoldStars extends StatelessWidget {
  const _GoldStars({required this.filled, required this.size});

  final int filled;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 3; i++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 1.2),
            child: CustomPaint(
              size: Size.square(size),
              painter: _StarPainter(filled: i < filled),
            ),
          ),
      ],
    );
  }
}

class _StarPainter extends CustomPainter {
  const _StarPainter({required this.filled});

  final bool filled;

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final outer = size.width * 0.48;
    final inner = outer * 0.42;
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final r = i.isEven ? outer : inner;
      final a = -math.pi / 2 + i * math.pi / 5;
      final p = c + Offset(math.cos(a) * r, math.sin(a) * r);
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    path.close();
    final color = filled ? const Color(0xFFE6B23C) : const Color(0xFFE7D3A4);
    canvas.drawPath(path, Paint()..color = color);
    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFFC4922E)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8,
    );
  }

  @override
  bool shouldRepaint(covariant _StarPainter oldDelegate) =>
      oldDelegate.filled != filled;
}

/// One dock button slot aligned to the reference wooden tray.
class HomeMenuUtilityDockSlot extends StatelessWidget {
  const HomeMenuUtilityDockSlot({
    super.key,
    required this.motion,
    required this.slotIndex,
    required this.stickersLabel,
    required this.todayLabel,
    required this.grownUpLabel,
    required this.onStickers,
    required this.onToday,
    required this.onGrownUp,
  });

  final AppMotion motion;
  final int slotIndex;
  final String stickersLabel;
  final String todayLabel;
  final String grownUpLabel;
  final VoidCallback onStickers;
  final VoidCallback onToday;
  final VoidCallback onGrownUp;

  @override
  Widget build(BuildContext context) {
    final slot = switch (slotIndex) {
      0 => (
          key: const Key('dock-stickers'),
          id: 'dock-stickers',
          asset: 'assets/clothes/images/ui/menu_dock_stickers.webp',
          label: stickersLabel,
          onTap: onStickers,
        ),
      1 => (
          key: const Key('dock-today'),
          id: 'dock-today',
          asset: 'assets/clothes/images/ui/menu_dock_today.webp',
          label: todayLabel,
          onTap: onToday,
        ),
      _ => (
          key: const Key('dock-grownup'),
          id: 'dock-grownup',
          asset: 'assets/clothes/images/ui/menu_dock_grownup.webp',
          label: grownUpLabel,
          onTap: onGrownUp,
        ),
    };
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxHeight < 72;
        return _RoundButton(
          key: slot.key,
          index: slotIndex,
          automationId: slot.id,
          asset: slot.asset,
          label: slot.label,
          accent: homeDockAccents[slotIndex.clamp(0, 2)],
          motion: motion,
          compact: compact,
          onTap: slot.onTap,
        );
      },
    );
  }
}

/// Stickers, today, and grown-up — shared with the aisle hub footer.
class HomeMenuUtilityDock extends StatelessWidget {
  const HomeMenuUtilityDock({
    super.key,
    required this.motion,
    required this.compact,
    required this.stickersLabel,
    required this.todayLabel,
    required this.grownUpLabel,
    required this.onStickers,
    required this.onToday,
    required this.onGrownUp,
  });

  final AppMotion motion;
  final bool compact;
  final String stickersLabel;
  final String todayLabel;
  final String grownUpLabel;
  final VoidCallback onStickers;
  final VoidCallback onToday;
  final VoidCallback onGrownUp;

  @override
  Widget build(BuildContext context) {
    return _UtilityCluster(
      motion: motion,
      compact: compact,
      stickersLabel: stickersLabel,
      todayLabel: todayLabel,
      grownUpLabel: grownUpLabel,
      onStickers: onStickers,
      onToday: onToday,
      onGrownUp: onGrownUp,
    );
  }
}

class _UtilityCluster extends StatelessWidget {
  const _UtilityCluster({
    required this.motion,
    required this.compact,
    required this.stickersLabel,
    required this.todayLabel,
    required this.grownUpLabel,
    required this.onStickers,
    required this.onToday,
    required this.onGrownUp,
  });

  final AppMotion motion;
  final bool compact;
  final String stickersLabel;
  final String todayLabel;
  final String grownUpLabel;
  final VoidCallback onStickers;
  final VoidCallback onToday;
  final VoidCallback onGrownUp;

  @override
  Widget build(BuildContext context) {
    final entries =
        <({Key key, String automationId, String asset, String label, VoidCallback onTap, int accentIndex})>[
      (
        key: const Key('dock-stickers'),
        automationId: 'dock-stickers',
        asset: 'assets/clothes/images/ui/menu_dock_stickers.webp',
        label: stickersLabel,
        onTap: onStickers,
        accentIndex: 0,
      ),
      (
        key: const Key('dock-today'),
        automationId: 'dock-today',
        asset: 'assets/clothes/images/ui/menu_dock_today.webp',
        label: todayLabel,
        onTap: onToday,
        accentIndex: 1,
      ),
      (
        key: const Key('dock-grownup'),
        automationId: 'dock-grownup',
        asset: 'assets/clothes/images/ui/menu_dock_grownup.webp',
        label: grownUpLabel,
        onTap: onGrownUp,
        accentIndex: 2,
      ),
    ];
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (var i = 0; i < entries.length; i++) ...[
          if (i > 0) SizedBox(width: compact ? 6 : 10),
          _RoundButton(
            key: entries[i].key,
            index: i,
            automationId: entries[i].automationId,
            asset: entries[i].asset,
            label: entries[i].label,
            accent: homeDockAccents[entries[i].accentIndex],
            motion: motion,
            compact: compact,
            onTap: entries[i].onTap,
          ),
        ],
      ],
    );
  }
}

/// Supermarket-style dock: gradient disc + accent label pill below.
class _RoundButton extends StatelessWidget {
  const _RoundButton({
    super.key,
    required this.index,
    required this.automationId,
    required this.asset,
    required this.label,
    required this.accent,
    required this.motion,
    required this.compact,
    required this.onTap,
  });

  final int index;
  final String automationId;
  final String asset;
  final String label;
  final Color accent;
  final AppMotion motion;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final room = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : 78.0;
        var gap = (room * 0.03).clamp(1.0, 4.0);
        var pillH = (room * 0.28).clamp(14.0, 30.0);
        var diameter = (room - pillH - gap).clamp(24.0, 108.0);
        final stack = diameter + gap + pillH;
        if (stack > room && stack > 0) {
          final scale = room / stack;
          diameter *= scale;
          pillH *= scale;
          gap *= scale;
        }
        final slotW =
            constraints.maxWidth.isFinite ? constraints.maxWidth : 0.0;
        final width = math.max(slotW, diameter * 1.36);
        return _round(context, room, diameter, pillH, gap, width);
      },
    );
  }

  Widget _round(
    BuildContext context,
    double room,
    double diameter,
    double pillH,
    double gap,
    double width,
  ) {
    final ring = compact ? 1.6 : 2.2;
    final pad = diameter * 0.07;
    final iconSize = diameter - pad * 2;
    final pillBorder = Color.lerp(accent, const Color(0xFFD7C4B0), 0.42)!;

    return Semantics(
      identifier: automationId,
      button: true,
      label: label,
      child: SweetPopIn(
        motion: motion,
        delay: Duration(milliseconds: 180 + index * 65),
        beginScale: 0.86,
        child: SweetTap(
          motion: motion,
          depth: 0.12,
          onTap: onTap,
          child: SizedBox(
            width: width,
            height: room,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SweetBob(
                  motion: motion,
                  amplitude: compact ? 2.5 : 4,
                  wobble: 0.012,
                  phase: index * 0.34,
                  child: Container(
                    width: diameter,
                    height: diameter,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color.lerp(accent, Colors.white, 0.38)!,
                          Color.lerp(accent, const Color(0xFFFFFBF6), 0.12)!,
                        ],
                      ),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.94),
                        width: ring,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: accent.withValues(alpha: 0.42),
                          blurRadius: compact ? 6 : 10,
                          offset: const Offset(0, 3),
                        ),
                        BoxShadow(
                          color: AppColors.ink.withValues(alpha: 0.14),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(pad),
                      child: ClipOval(
                        child: Image.asset(
                          asset,
                          width: iconSize,
                          height: iconSize,
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.high,
                          excludeFromSemantics: true,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: gap),
                Container(
                  width: width,
                  height: pillH,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color.lerp(accent, Colors.white, 0.58)!,
                        const Color(0xFFFFF6EE),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(pillH),
                    border: Border.all(color: pillBorder, width: 1.2),
                    boxShadow: [
                      BoxShadow(
                        color: accent.withValues(alpha: 0.22),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      style: context.playType.navTabCompact.copyWith(
                        color: Color.lerp(
                          accent,
                          const Color(0xFF5C3D32),
                          0.72,
                        ),
                        fontWeight: FontWeight.w800,
                        fontSize: pillH * 0.52,
                        height: 1,
                        shadows: const [],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FencePainter extends CustomPainter {
  const _FencePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final wood = Paint()..color = const Color(0xFF9A7048);
    final railY = size.height * 0.35;
    canvas.drawLine(Offset(0, railY), Offset(size.width, railY), wood);
    canvas.drawLine(
      Offset(0, size.height * 0.72),
      Offset(size.width, size.height * 0.72),
      wood,
    );
    final postW = size.width * 0.08;
    for (var i = 0; i < 5; i++) {
      final x = i * (size.width / 4) - postW / 2;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, size.height * 0.08, postW, size.height * 0.88),
          Radius.circular(postW * 0.3),
        ),
        wood,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Hand-drawn pill silhouette shared by clip + edge wash (reference cards).
abstract final class _CategoryPillGeometry {
  static Path path(Size size, int variant) {
    final w = size.width;
    final h = size.height;
    final r = h * 0.5;
    final amp = 0.9 + (variant % 5) * 0.12;
    final phase = variant * 0.65;
    final path = Path();
    path.moveTo(r, 0);
    for (var x = r; x <= w - r; x += 2.5) {
      final t = (x - r) / math.max(w - 2 * r, 1);
      final y = math.sin(t * math.pi * 3.1 + phase) * amp;
      path.lineTo(x, y);
    }
    path.arcToPoint(Offset(w - r, h), radius: Radius.circular(r), clockwise: true);
    for (var x = w - r; x >= r; x -= 2.5) {
      final t = (x - r) / math.max(w - 2 * r, 1);
      final y = h + math.sin(t * math.pi * 3.1 + phase + 1.4) * amp;
      path.lineTo(x, y);
    }
    path.arcToPoint(Offset(r, 0), radius: Radius.circular(r), clockwise: true);
    path.close();
    return path;
  }
}

class _CategoryPillClipper extends CustomClipper<Path> {
  const _CategoryPillClipper({required this.variant});

  final int variant;

  @override
  Path getClip(Size size) => _CategoryPillGeometry.path(size, variant);

  @override
  bool shouldReclip(covariant _CategoryPillClipper oldClipper) =>
      oldClipper.variant != variant;
}

class _CategoryPanelFramePainter extends CustomPainter {
  const _CategoryPanelFramePainter({required this.tint, required this.variant});

  final Color tint;
  final int variant;

  @override
  void paint(Canvas canvas, Size size) {
    final path = _CategoryPillGeometry.path(size, variant);
    final edge = Color.lerp(tint, const Color(0xFF8A6848), 0.38)!;
    canvas.drawPath(
      path,
      Paint()
        ..color = edge.withValues(alpha: 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.8
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5),
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = edge.withValues(alpha: 0.12)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
  }

  @override
  bool shouldRepaint(covariant _CategoryPanelFramePainter oldDelegate) =>
      oldDelegate.tint != tint || oldDelegate.variant != variant;
}

class _HangingSignPainter extends CustomPainter {
  const _HangingSignPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rope = Paint()
      ..color = const Color(0xFF8B6848)
      ..strokeWidth = size.width * 0.018
      ..strokeCap = StrokeCap.round;
    final leftRope = size.width * 0.28;
    final rightRope = size.width * 0.72;
    canvas.drawLine(Offset(leftRope, 0), Offset(leftRope, size.height * 0.38), rope);
    canvas.drawLine(Offset(rightRope, 0), Offset(rightRope, size.height * 0.38), rope);

    final board = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.12,
        size.height * 0.34,
        size.width * 0.76,
        size.height * 0.58,
      ),
      Radius.circular(size.height * 0.08),
    );
    canvas.drawRRect(
      board,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: const [
            Color(0xFFF0D4B0),
            Color(0xFFDDB88A),
            Color(0xFFC99A6A),
          ],
        ).createShader(board.outerRect),
    );
    canvas.drawRRect(
      board,
      Paint()
        ..color = const Color(0xFF986A48).withValues(alpha: 0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    final grain = Paint()
      ..color = const Color(0x33865A42)
      ..strokeWidth = 1;
    for (var i = 1; i <= 3; i++) {
      final y = board.top + board.height * (i / 4);
      canvas.drawLine(
        Offset(board.left + 8, y),
        Offset(board.right - 8, y),
        grain,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SpeechBubblePainter extends CustomPainter {
  const _SpeechBubblePainter({required this.flipTail});

  final bool flipTail;

  @override
  void paint(Canvas canvas, Size size) {
    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(2, 2, size.width - 4, size.height * 0.78),
      Radius.circular(size.height * 0.22),
    );
    final tailX = flipTail ? size.width * 0.18 : size.width * 0.12;
    final tail = Path()
      ..moveTo(tailX, size.height * 0.72)
      ..lineTo(tailX - size.width * 0.06, size.height - 2)
      ..lineTo(tailX + size.width * 0.08, size.height * 0.68)
      ..close();
    final fill = Paint()..color = const Color(0xFFFDF8F2);
    final edge = Paint()
      ..color = const Color(0x33865A42)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawRRect(body, fill);
    canvas.drawPath(tail, fill);
    canvas.drawRRect(body, edge);
    canvas.drawPath(tail, edge);
    final wash = Paint()..color = const Color(0x18C4A484);
    canvas.drawOval(
      Rect.fromLTWH(size.width * 0.1, 4, size.width * 0.5, size.height * 0.35),
      wash,
    );
  }

  @override
  bool shouldRepaint(covariant _SpeechBubblePainter oldDelegate) =>
      oldDelegate.flipTail != flipTail;
}

class _HouseIconPainter extends CustomPainter {
  const _HouseIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF7A5238)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.shortestSide * 0.07
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final w = size.width;
    final h = size.height;
    final roof = Path()
      ..moveTo(w * 0.22, h * 0.48)
      ..lineTo(w * 0.50, h * 0.24)
      ..lineTo(w * 0.78, h * 0.48);
    canvas.drawPath(roof, paint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.30, h * 0.48, w * 0.40, h * 0.30),
        const Radius.circular(2),
      ),
      paint,
    );
    canvas.drawLine(
      Offset(w * 0.50, h * 0.78),
      Offset(w * 0.50, h * 0.62),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SignLeafPainter extends CustomPainter {
  const _SignLeafPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final leaf = Path()
      ..moveTo(size.width * 0.15, size.height * 0.85)
      ..quadraticBezierTo(
        size.width * 0.05,
        size.height * 0.2,
        size.width * 0.72,
        size.height * 0.12,
      )
      ..quadraticBezierTo(
        size.width * 0.95,
        size.height * 0.55,
        size.width * 0.15,
        size.height * 0.85,
      )
      ..close();
    canvas.drawPath(leaf, Paint()..color = const Color(0xFF7AAF72));
    canvas.drawLine(
      Offset(size.width * 0.28, size.height * 0.7),
      Offset(size.width * 0.62, size.height * 0.28),
      Paint()
        ..color = const Color(0xFF5E8C58)
        ..strokeWidth = 1.2
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SignHeartPainter extends CustomPainter {
  const _SignHeartPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final heart = Path()
      ..moveTo(w * 0.5, h * 0.88)
      ..cubicTo(w * -0.05, h * 0.45, w * 0.18, h * 0.05, w * 0.5, h * 0.32)
      ..cubicTo(w * 0.82, h * 0.05, w * 1.05, h * 0.45, w * 0.5, h * 0.88)
      ..close();
    canvas.drawPath(heart, Paint()..color = const Color(0xFFE07A7A));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WoodDiscPainter extends CustomPainter {
  const _WoodDiscPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: const [Color(0xFFFFF6EC), Color(0xFFEEDCC4), Color(0xFFDCC4A4)],
          stops: const [0.2, 0.72, 1],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    canvas.drawCircle(
      c,
      r - 0.5,
      Paint()
        ..color = const Color(0x44986A48)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WatercolorPanelPainter extends CustomPainter {
  const _WatercolorPanelPainter({required this.tint, required this.variant});

  final Color tint;
  final int variant;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final path = _CategoryPillGeometry.path(size, variant);
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(tint, Colors.white, 0.42)!,
            tint,
            Color.lerp(tint, const Color(0xFFFFFBF6), 0.18)!,
          ],
          stops: const [0, 0.58, 1],
        ).createShader(rect),
    );
    canvas.drawPath(
      path,
      Paint()
        ..shader = RadialGradient(
          center: Alignment.center,
          radius: 0.95,
          colors: [
            Colors.transparent,
            Color.lerp(tint, const Color(0xFF8A6848), 0.15)!
                .withValues(alpha: 0.14),
          ],
          stops: const [0.55, 1],
        ).createShader(rect),
    );
    final rng = math.Random(variant + 11);
    for (var i = 0; i < 5; i++) {
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(
            size.width * (0.15 + rng.nextDouble() * 0.7),
            size.height * (0.2 + rng.nextDouble() * 0.6),
          ),
          width: size.width * (0.18 + rng.nextDouble() * 0.2),
          height: size.height * (0.15 + rng.nextDouble() * 0.25),
        ),
        Paint()..color = tint.withValues(alpha: 0.12 + rng.nextDouble() * 0.1),
      );
    }
    canvas.drawOval(
      Rect.fromLTWH(size.width * 0.04, 1, size.width * 0.42, size.height * 0.45),
      Paint()..color = Colors.white.withValues(alpha: 0.14),
    );
  }

  @override
  bool shouldRepaint(covariant _WatercolorPanelPainter oldDelegate) =>
      oldDelegate.tint != tint || oldDelegate.variant != variant;
}
