import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/progress/progress_scope.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_surfaces.dart';
import '../../core/theme/app_motion.dart';
import '../../data/catalogs/game_catalog.dart';
import '../../domain/models/play_mode.dart';
import '../../shared/navigation/play_screen_audio.dart';
import '../../shared/services/audio_service.dart';
import '../../shared/services/victory_flow.dart';
import '../../shared/widgets/item_illustration.dart';
import '../../shared/widgets/play_stage.dart';
import '../world/presentation/widgets/world_play_chrome.dart';
import '../game/play_toys.dart';
import 'coloring_artwork.dart';
import 'coloring_page.dart';

/// Sizes the colouring page and side rails so the picture fills the stage.
@immutable
class _ColorStageLayout {
  const _ColorStageLayout({
    required this.canvasSide,
    required this.toolButtonSize,
    required this.swatchSize,
    required this.railWidth,
  });

  final double canvasSide;
  final double toolButtonSize;
  final double swatchSize;
  final double railWidth;

  static const _railMargin = 4.0;

  double get frameInset => (canvasSide * 0.01).clamp(2.0, 5.0);

  double get cornerRadius => (canvasSide * 0.055).clamp(14.0, 26.0);

  static double footerReserve({
    required bool hasFooter,
    required bool showNext,
    required bool compact,
  }) {
    if (!hasFooter) {
      return 0;
    }
    if (showNext) {
      return compact ? 58.0 : 72.0;
    }
    return compact ? 22.0 : 28.0;
  }

  static _ColorStageLayout forStage(
    Size size, {
    required double footerBand,
    required bool compact,
  }) {
    final maxHeight = math.max(size.height - footerBand, 120.0);

    var bestSide = 0.0;
    var bestTool = compact ? 40.0 : 48.0;
    var bestSwatch = compact ? 36.0 : 42.0;
    var bestRail = _railWidth(bestTool, bestSwatch);

    for (var toolSize = 48.0; toolSize >= 34.0; toolSize -= 2) {
      for (var swatch = 44.0; swatch >= 32.0; swatch -= 2) {
        final rail = _railWidth(toolSize, swatch) + _railMargin;
        final side = math.min(size.width - rail, maxHeight);
        if (side > bestSide + 0.5) {
          bestSide = side;
          bestTool = toolSize;
          bestSwatch = swatch;
          bestRail = rail - _railMargin;
        } else if ((side - bestSide).abs() < 0.5 && rail < bestRail + _railMargin) {
          bestSide = side;
          bestTool = toolSize;
          bestSwatch = swatch;
          bestRail = rail - _railMargin;
        }
      }
    }

    if (bestSide <= 0) {
      bestSide = math.max(math.min(size.width * 0.72, maxHeight), 140);
      bestRail = _railWidth(bestTool, bestSwatch);
    }

    return _ColorStageLayout(
      canvasSide: bestSide,
      toolButtonSize: bestTool,
      swatchSize: bestSwatch,
      railWidth: bestRail,
    );
  }

  static double _toolsWidth(double buttonSize) => buttonSize + 6;

  static double _paletteWidth(double swatchSize) => swatchSize + 8;

  static double _railWidth(double toolSize, double swatchSize) =>
      math.max(_toolsWidth(toolSize), _paletteWidth(swatchSize));
}

/// A colouring book page for the same artwork the child meets everywhere else
/// in the app. Tapping pours colour into a shape, dragging draws with a crayon.
class ColorScreen extends StatefulWidget {
  const ColorScreen({
    super.key,
    required this.categoryId,
    this.promoCapture = false,
  });

  final String categoryId;
  final bool promoCapture;

  @override
  State<ColorScreen> createState() => _ColorScreenState();
}

class _ColorScreenState extends State<ColorScreen> {
  /// Crayon box. The picture's own colours are appended to this on load.
  static const _basePalette = <Color>[
    Color(0xFFE05B5B),
    Color(0xFFF08A3C),
    Color(0xFFF4C430),
    Color(0xFF7FBF4D),
    Color(0xFF2FA37C),
    Color(0xFF3E9BD6),
    Color(0xFF3B5FA8),
    Color(0xFF8E6BC4),
    Color(0xFFE071A8),
    Color(0xFF8B5E3C),
    Color(0xFF5C5560),
    Color(0xFFFFFDFA),
  ];

  static const _brushWidths = <double>[0.035, 0.07, 0.12];

  var _index = 0;
  var _colorIndex = 0;
  var _tool = ColoringTool.fill;
  var _brushStep = 1;
  var _revision = 0;
  var _showReference = false;
  var _celebrated = false;
  var _advancing = false;

  /// Where the last pour landed, so a splash can be played there.
  _Splash? _splash;
  var _splashCount = 0;

  /// Crayon trail sparks (throttled so drag stays smooth).
  _Splash? _brushSpark;
  var _brushSparkCount = 0;
  DateTime? _lastBrushSparkAt;

  ColoringPage? _page;
  ColoringBoard? _board;
  ui.Image? _fillImage;
  ui.Image? _outlineImage;
  Object? _error;
  var _loadToken = 0;
  var _fillJob = 0;

  List<Color> _palette = _basePalette;

  Color get _paintColor => _palette[_colorIndex.clamp(0, _palette.length - 1)];

  double get _brushWidth => _brushWidths[_brushStep];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    PlayScreenAudio.stop();
    _fillImage?.dispose();
    _outlineImage?.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final token = ++_loadToken;
    final itemId = GameCatalog.byId(widget.categoryId).items[_index].id;

    setState(() {
      _page = null;
      _board = null;
      _error = null;
      _showReference = false;
      _splash = null;
      _fillImage?.dispose();
      _fillImage = null;
      _outlineImage?.dispose();
      _outlineImage = null;
    });

    try {
      final page = await ColoringLibrary.load(itemId);
      final board = ColoringBoard(page);
      final outline = await buildOutlineImage(page);
      final fill = await buildFillImage(page, board.regionColors);
      if (!mounted || token != _loadToken) {
        outline.dispose();
        fill.dispose();
        return;
      }
      setState(() {
        _page = page;
        _board = board;
        _outlineImage = outline;
        _fillImage = fill;
        _palette = [..._basePalette, ...page.suggestedPalette()];
        _colorIndex = _colorIndex.clamp(0, _palette.length - 1);
        _revision++;
      });
    } catch (error) {
      if (!mounted || token != _loadToken) {
        return;
      }
      setState(() => _error = error);
    }
  }

  Future<void> _refreshFill() async {
    final page = _page;
    final board = _board;
    if (page == null || board == null) {
      return;
    }
    final token = _loadToken;
    final job = ++_fillJob;
    final image = await buildFillImage(page, board.regionColors);
    // A rapid burst of taps can finish out of order, so only the newest
    // rebuild is allowed to reach the screen.
    if (!mounted || token != _loadToken || job != _fillJob) {
      image.dispose();
      return;
    }
    setState(() {
      _fillImage?.dispose();
      _fillImage = image;
      _revision++;
    });
  }

  Offset? _fractionOf(Offset local, Size size) {
    if (size.isEmpty) {
      return null;
    }
    return Offset(local.dx / size.width, local.dy / size.height);
  }

  void _triggerBrushSpark(Offset fraction) {
    if (_tool != ColoringTool.brush) {
      return;
    }
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    if (motion.isQuiet || !motion.showParticles) {
      return;
    }
    final now = DateTime.now();
    if (_lastBrushSparkAt != null &&
        now.difference(_lastBrushSparkAt!) <
            const Duration(milliseconds: 85)) {
      return;
    }
    _lastBrushSparkAt = now;
    setState(() {
      _brushSpark = _Splash(
        id: ++_brushSparkCount,
        at: fraction,
        color: _paintColor,
      );
    });
  }

  void _onPointerDown(Offset fraction) {
    final board = _board;
    if (board == null || _showReference) {
      return;
    }
    final settings = SettingsScope.of(context).settings;

    switch (_tool) {
      case ColoringTool.fill:
        if (board.fillAt(fraction, _paintColor)) {
          AudioHub.instance.sparkle(settings);
          setState(() {
            _splash = _Splash(
              id: ++_splashCount,
              at: fraction,
              color: _paintColor,
            );
          });
          _refreshFill();
          _syncCompletion();
        }
      case ColoringTool.brush:
        board.beginStroke(fraction, _paintColor, _brushWidth);
        AudioHub.instance.tap(settings);
        _triggerBrushSpark(fraction);
        setState(() => _revision++);
      case ColoringTool.eraser:
        if (board.eraseAt(fraction, _brushWidth, first: true)) {
          AudioHub.instance.tap(settings);
          _refreshFill();
          _syncCompletion();
        }
    }
  }

  void _onPointerMove(Offset fraction) {
    final board = _board;
    if (board == null || _showReference) {
      return;
    }
    switch (_tool) {
      case ColoringTool.fill:
        break;
      case ColoringTool.brush:
        board.extendStroke(fraction);
        _triggerBrushSpark(fraction);
        setState(() => _revision++);
      case ColoringTool.eraser:
        if (board.eraseAt(fraction, _brushWidth, first: false)) {
          _refreshFill();
          _syncCompletion();
        }
    }
  }

  void _onPointerUp() {
    final board = _board;
    if (board == null) {
      return;
    }
    if (_tool == ColoringTool.brush) {
      board.endStroke();
      setState(() => _revision++);
      _syncCompletion();
    }
  }

  void _syncCompletion() {
    final board = _board;
    if (board == null) {
      return;
    }
    final ready = board.coverage >= ColoringBoard.completionThreshold;
    if (!ready && _celebrated) {
      setState(() {
        _celebrated = false;
      });
      return;
    }
    if (ready && !_celebrated) {
      _celebrateReady();
    }
  }

  Future<void> _celebrateReady() async {
    final board = _board;
    if (board == null ||
        board.coverage < ColoringBoard.completionThreshold ||
        _celebrated) {
      return;
    }
    setState(() {
      _celebrated = true;
      _advancing = true;
    });
    if (!mounted) {
      return;
    }
    final items = GameCatalog.byId(widget.categoryId).items;
    await VictoryFlow.celebrate(
      context: context,
      finalRound: _index >= items.length - 1,
    );
    if (mounted) {
      setState(() {
        _advancing = false;
      });
    }
  }

  Future<void> _goToNextPicture() async {
    if (_advancing) {
      return;
    }
    setState(() => _advancing = true);
    await _next();
    if (mounted) {
      setState(() => _advancing = false);
    }
  }

  void _undo() {
    final board = _board;
    if (board == null || !board.canUndo) {
      return;
    }
    board.undo();
    AudioHub.instance.tap(SettingsScope.of(context).settings);
    _refreshFill();
    _syncCompletion();
  }

  void _clear() {
    final board = _board;
    if (board == null) {
      return;
    }
    board.clear();
    AudioHub.instance.tap(SettingsScope.of(context).settings);
    setState(() {
      _celebrated = false;
    });
    _refreshFill();
  }

  Future<void> _next() async {
    final items = GameCatalog.byId(widget.categoryId).items;
    final progress = ProgressScope.maybeOf(context);
    await progress?.collect(items[_index].id);
    if (!mounted) {
      return;
    }
    if (_index >= items.length - 1) {
      await progress?.markExplore(widget.categoryId);
      if (mounted) {
        Navigator.of(context).pop();
      }
      return;
    }
    setState(() {
      _index += 1;
      _celebrated = false;
    });
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final settings = SettingsScope.of(context).settings;
    final motion = AppMotion.fromSettings(settings);
    final category = GameCatalog.byId(widget.categoryId);
    final item = category.items[_index];
    final board = _board;

    final promo = widget.promoCapture;

    final showNext = board != null &&
        board.coverage >= ColoringBoard.completionThreshold &&
        !_advancing;

    return PlayStage(
      pictureOnly: true,
      promoCapture: promo,
      picturePadding: promo
          ? EdgeInsets.zero
          : const EdgeInsets.fromLTRB(4, 2, 4, 4),
      backdrop: WorldPlayChrome.backdrop(
        context,
        category.id,
        playMode: PlayMode.color,
      ),
      leading: promo ? null : const StageBackButton(),
      actions: promo
          ? const []
          : [
              StageButton(
                tooltip: LearnCopy.of(context, 'undoPaint'),
                icon: Icons.undo_rounded,
                onPressed: _undo,
              ),
              StageButton(
                tooltip: LearnCopy.of(context, 'clearPaint'),
                icon: Icons.refresh_rounded,
                onPressed: _clear,
              ),
            ],
      footer: promo || board == null
          ? const []
          : [
              _CoverageMeter(
                coverage: board.coverage,
                target: ColoringBoard.completionThreshold,
                motion: motion,
              ),
              if (showNext)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: CandyActionButton(
                    label: LearnCopy.of(context, 'nextPicture'),
                    onPressed: _goToNextPicture,
                  ),
                ),
            ],
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxHeight < 300;
          final layout = _ColorStageLayout.forStage(
            Size(constraints.maxWidth, constraints.maxHeight),
            footerBand: _ColorStageLayout.footerReserve(
              hasFooter: !promo && board != null,
              showNext: showNext,
              compact: compact,
            ),
            compact: compact,
          );
          return Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Center(
                  child: SizedBox(
                    width: layout.canvasSide,
                    height: layout.canvasSide,
                    child: _buildCanvas(
                      itemId: item.id,
                      layout: layout,
                      frameTint: category.themeColor,
                    ),
                  ),
                ),
              ),
              SizedBox(width: _ColorStageLayout._railMargin),
              SizedBox(
                width: layout.railWidth,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _ToolBar(
                      tool: _tool,
                      brushStep: _brushStep,
                      showingReference: _showReference,
                      buttonSize: layout.toolButtonSize,
                      onToolChanged: (tool) {
                        AudioHub.instance.tap(settings);
                        setState(() => _tool = tool);
                      },
                      onBrushStep: () {
                        AudioHub.instance.tap(settings);
                        setState(
                          () => _brushStep =
                              (_brushStep + 1) % _brushWidths.length,
                        );
                      },
                      onToggleReference: () {
                        AudioHub.instance.tap(settings);
                        setState(() => _showReference = !_showReference);
                      },
                    ),
                    SizedBox(height: compact ? 4 : 6),
                    Expanded(
                      child: _Palette(
                        colors: _palette,
                        selected: _colorIndex,
                        swatchSize: layout.swatchSize,
                        onSelected: (index) {
                          AudioHub.instance.tap(settings);
                          setState(() {
                            _colorIndex = index;
                            if (_tool == ColoringTool.eraser) {
                              _tool = ColoringTool.fill;
                            }
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCanvas({
    required String itemId,
    required _ColorStageLayout layout,
    required Color frameTint,
  }) {
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            LearnCopy.of(context, 'colorMissing'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: AppColors.mutedInk),
          ),
        ),
      );
    }

    final board = _board;
    final radius = layout.cornerRadius;
    final inset = layout.frameInset;

    return DecoratedBox(
      decoration: AppSurfaces.pictureFrame(
        tint: frameTint,
        outerRadius: radius + inset,
      ),
      child: Padding(
        padding: EdgeInsets.all(inset),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: ColoredBox(
            color: AppSurfaces.pictureWell,
            child: board == null
                ? const Center(child: CircularProgressIndicator())
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final size = constraints.biggest;
                      return Stack(
                        fit: StackFit.expand,
                        children: [
                          Listener(
                            behavior: HitTestBehavior.opaque,
                            onPointerDown: (event) {
                              final fraction = _fractionOf(
                                event.localPosition,
                                size,
                              );
                              if (fraction != null) {
                                _onPointerDown(fraction);
                              }
                            },
                            onPointerMove: (event) {
                              final fraction = _fractionOf(
                                event.localPosition,
                                size,
                              );
                              if (fraction != null) {
                                _onPointerMove(fraction);
                              }
                            },
                            onPointerUp: (_) => _onPointerUp(),
                            onPointerCancel: (_) => _onPointerUp(),
                            child: CustomPaint(
                              size: size,
                              painter: ColoringPainter(
                                fill: _fillImage,
                                outline: _outlineImage,
                                strokes: board.strokes,
                                activeStroke: board.activeStroke,
                                revision: _revision,
                              ),
                            ),
                          ),
                          if (_splash != null)
                            IgnorePointer(
                              child: _PaintSplash(
                                key: ValueKey('pour-${_splash!.id}'),
                                at: _splash!.at,
                                color: _splash!.color,
                                motion: AppMotion.fromSettings(
                                  SettingsScope.of(context).settings,
                                ),
                                bold: true,
                              ),
                            ),
                          if (_brushSpark != null)
                            IgnorePointer(
                              child: _BrushSparkLayer(
                                splash: _brushSpark!,
                                motion: AppMotion.fromSettings(
                                  SettingsScope.of(context).settings,
                                ),
                              ),
                            ),
                          IgnorePointer(
                            child: AnimatedOpacity(
                              opacity: _showReference ? 1 : 0,
                              duration: const Duration(milliseconds: 220),
                              child: ColoredBox(
                                color: const Color(0xFFFFFDFA),
                                child: Padding(
                                  padding: EdgeInsets.all(inset + 4),
                                  child: ItemIllustration(
                                    itemId: itemId,
                                    size: size.shortestSide - inset * 2,
                                  ),
                                ),
                              ),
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

/// The pour that is currently being celebrated on the canvas.
@immutable
class _Splash {
  const _Splash({required this.id, required this.at, required this.color});

  /// Changes with every pour, so the widget is rebuilt from scratch and its
  /// animation restarts even when two taps land in the same place.
  final int id;

  final Offset at;
  final Color color;
}

/// A ring of colour spreading from where a shape was filled.
///
/// Pouring colour is the main thing a child does here and it is otherwise
/// completely silent on screen: the shape simply is a different colour on the
/// next frame. The splash is what makes it feel like something happened.
class _BrushSparkLayer extends StatelessWidget {
  const _BrushSparkLayer({
    required this.splash,
    required this.motion,
  });

  final _Splash splash;
  final AppMotion motion;

  @override
  Widget build(BuildContext context) {
    if (motion.isQuiet || !motion.showParticles) {
      return const SizedBox.shrink();
    }
    return Stack(
      fit: StackFit.expand,
      children: [
        Align(
          alignment: Alignment(
            splash.at.dx * 2 - 1,
            splash.at.dy * 2 - 1,
          ),
          child: MiniPointBurst(
            key: ValueKey('brush-${splash.id}'),
            motion: motion,
            tint: splash.color,
            intensity: 0.85,
          ),
        ),
      ],
    );
  }
}

class _PaintSplash extends StatefulWidget {
  const _PaintSplash({
    super.key,
    required this.at,
    required this.color,
    required this.motion,
    this.bold = false,
  });

  final Offset at;
  final Color color;
  final AppMotion motion;
  final bool bold;

  @override
  State<_PaintSplash> createState() => _PaintSplashState();
}

class _PaintSplashState extends State<_PaintSplash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.motion.isQuiet
          ? Duration.zero
          : widget.bold
              ? widget.motion.land
              : widget.motion.snap,
    );
    if (!widget.motion.isQuiet) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.motion.isQuiet) {
      return const SizedBox.shrink();
    }
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: _SplashPainter(
            at: widget.at,
            color: widget.color,
            t: Curves.easeOutCubic.transform(_controller.value),
            bold: widget.bold,
            strength: widget.motion.particleStrength,
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

class _SplashPainter extends CustomPainter {
  const _SplashPainter({
    required this.at,
    required this.color,
    required this.t,
    this.bold = false,
    this.strength = 1,
  });

  final Offset at;
  final Color color;
  final double t;
  final bool bold;
  final double strength;

  @override
  void paint(Canvas canvas, Size size) {
    final centre = Offset(at.dx * size.width, at.dy * size.height);
    final scale = bold ? 1.35 : 1.0;
    final radius =
        size.shortestSide * (0.04 + t * (bold ? 0.22 : 0.16)) * scale * strength;
    final fade = (1 - t).clamp(0.0, 1.0);
    final ringT = (t / 0.32).clamp(0.0, 1.0);
    if (bold && ringT > 0 && ringT < 1) {
      canvas.drawCircle(
        centre,
        radius * (0.55 + ringT * 0.9),
        Paint()
          ..color = color.withValues(alpha: 0.42 * (1 - ringT))
          ..style = PaintingStyle.stroke
          ..strokeWidth = size.shortestSide * 0.012 * strength,
      );
    }
    canvas.drawCircle(
      centre,
      radius,
      Paint()
        ..color = color.withValues(alpha: (bold ? 0.62 : 0.5) * fade)
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.shortestSide * 0.014 * fade * strength
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.6),
    );
    canvas.drawCircle(
      centre,
      radius * 0.55,
      Paint()..color = color.withValues(alpha: (bold ? 0.28 : 0.18) * fade),
    );
    if (bold) {
      for (var i = 0; i < 8; i++) {
        final angle = (i / 8) * math.pi * 2 + t * 0.8;
        final dist = radius * 0.65 * Curves.easeOut.transform(t);
        final p = centre + Offset(math.cos(angle) * dist, math.sin(angle) * dist);
        canvas.drawCircle(
          p,
          3.2 * fade * strength,
          Paint()..color = color.withValues(alpha: 0.7 * fade),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SplashPainter oldDelegate) =>
      oldDelegate.t != t ||
      oldDelegate.at != at ||
      oldDelegate.color != color ||
      oldDelegate.bold != bold;
}

/// How much of the picture has colour in it yet.
///
/// Children finish a page far more often when they can see it filling up, and
/// it gives the crayons somewhere to lead.
class _CoverageMeter extends StatelessWidget {
  const _CoverageMeter({
    required this.coverage,
    required this.target,
    required this.motion,
  });

  final double coverage;
  final double target;
  final AppMotion motion;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 240),
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(end: coverage.clamp(0.0, 1.0)),
          duration: motion.snap == Duration.zero
              ? const Duration(milliseconds: 1)
              : motion.snap * 1.6,
          curve: Curves.easeOut,
          builder: (context, value, _) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(9),
              child: SizedBox(
                height: 10,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const ColoredBox(color: Color(0x33FFFFFF)),
                    FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: value,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: value >= target
                                ? const [
                                    Color(0xFFE6C25A),
                                    Color(0xFFB7E3D0),
                                  ]
                                : const [
                                    Color(0xFFF4C6D7),
                                    Color(0xFFB7E3D0),
                                  ],
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment(target * 2 - 1, 0),
                      child: Container(
                        width: 2,
                        color: const Color(0xAA2E2733),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// The tools, standing in a column beside the page like pens in a cup.
class _ToolBar extends StatelessWidget {
  const _ToolBar({
    required this.tool,
    required this.brushStep,
    required this.showingReference,
    required this.buttonSize,
    required this.onToolChanged,
    required this.onBrushStep,
    required this.onToggleReference,
  });

  final ColoringTool tool;
  final int brushStep;
  final bool showingReference;
  final double buttonSize;
  final ValueChanged<ColoringTool> onToolChanged;
  final VoidCallback onBrushStep;
  final VoidCallback onToggleReference;

  @override
  Widget build(BuildContext context) {
    final buttons = <Widget>[
      _ToolButton(
        icon: Icons.format_color_fill_rounded,
        label: LearnCopy.of(context, 'toolFill'),
        selected: tool == ColoringTool.fill,
        size: buttonSize,
        onPressed: () => onToolChanged(ColoringTool.fill),
      ),
      _ToolButton(
        icon: Icons.brush_rounded,
        label: LearnCopy.of(context, 'toolBrush'),
        selected: tool == ColoringTool.brush,
        size: buttonSize,
        onPressed: () => onToolChanged(ColoringTool.brush),
      ),
      _ToolButton(
        icon: Icons.cleaning_services_rounded,
        label: LearnCopy.of(context, 'toolEraser'),
        selected: tool == ColoringTool.eraser,
        size: buttonSize,
        onPressed: () => onToolChanged(ColoringTool.eraser),
      ),
      _ToolButton(
        icon: switch (brushStep) {
          0 => Icons.circle_outlined,
          1 => Icons.circle,
          _ => Icons.brightness_1_rounded,
        },
        label: LearnCopy.of(context, 'toolSize'),
        selected: false,
        size: buttonSize,
        onPressed: onBrushStep,
      ),
      _ToolButton(
        icon: showingReference
            ? Icons.visibility_off_rounded
            : Icons.visibility_rounded,
        label: LearnCopy.of(context, 'toolPeek'),
        selected: showingReference,
        size: buttonSize,
        onPressed: onToggleReference,
      ),
    ];

    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x55FFFFFF),
        borderRadius: BorderRadius.circular(buttonSize),
        border: Border.all(color: const Color(0x66FFFFFF), width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(3),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (index, button) in buttons.indexed) ...[
                if (index > 0) const SizedBox(height: 6),
                button,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ToolButton extends StatelessWidget {
  const _ToolButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.size,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final double size;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      // The Semantics below already carries the label; letting the tooltip
      // contribute one too makes a reader announce "Fill Fill".
      excludeFromSemantics: true,
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        child: Material(
          color: selected ? AppColors.mint : const Color(0xEEFFFCF8),
          shape: const CircleBorder(),
          elevation: selected ? 3 : 1,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onPressed,
            child: SizedBox(
              width: size,
              height: size,
              child: Icon(icon, color: AppColors.ink, size: size * 0.5),
            ),
          ),
        ),
      ),
    );
  }
}

/// The crayon box: a scrolling column of colours down the edge of the stage.
class _Palette extends StatelessWidget {
  const _Palette({
    required this.colors,
    required this.selected,
    required this.swatchSize,
    required this.onSelected,
  });

  final List<Color> colors;
  final int selected;
  final double swatchSize;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: swatchSize + 8,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0x55FFFFFF),
          borderRadius: BorderRadius.circular(swatchSize),
          border: Border.all(color: const Color(0x66FFFFFF), width: 1.5),
        ),
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          itemCount: colors.length,
          separatorBuilder: (context, index) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final isSelected = index == selected;
            return Semantics(
              button: true,
              selected: isSelected,
              // A bare circle of colour carries no name of its own, so without
              // this the palette is two dozen unlabelled buttons.
              label: LearnCopy.of(context, 'paintSwatch', count: index + 1),
              child: GestureDetector(
                onTap: () => onSelected(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: swatchSize,
                  height: swatchSize * 1.35,
                  decoration: BoxDecoration(
                    color: colors[index],
                    borderRadius: BorderRadius.circular(swatchSize * 0.22),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.ink
                          : const Color(0x66FFFFFF),
                      width: isSelected ? 4 : 2,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x1A000000),
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      margin: EdgeInsets.only(top: swatchSize * 0.06),
                      width: swatchSize * 0.82,
                      height: swatchSize * 0.16,
                      decoration: BoxDecoration(
                        color: const Color(0xCCFFFDF7),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
