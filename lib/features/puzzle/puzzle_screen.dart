import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/progress/progress_scope.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_surfaces.dart';
import '../../core/theme/app_motion.dart';
import '../../data/catalogs/game_catalog.dart';
import '../world/data/product_pictogram_bridge.dart';
import '../world/data/world_catalog.dart';
import '../../domain/models/play_mode.dart';
import '../../shared/navigation/play_screen_audio.dart';
import '../../shared/services/audio_service.dart';
import '../../shared/services/feedback_service.dart';
import '../../shared/services/victory_flow.dart';
import '../../shared/widgets/play_stage.dart';
import '../world/presentation/widgets/world_play_chrome.dart';
import '../game/play_toys.dart';
import 'puzzle_pieces.dart';

/// How large the board and tray should be for the stage the child is playing on.
@immutable
class _PuzzleLayout {
  const _PuzzleLayout({
    required this.boardSide,
    required this.trayCell,
    required this.trayWidth,
    required this.trayColumns,
  });

  final double boardSide;
  final double trayCell;
  final double trayWidth;
  final int trayColumns;

  static const _gap = 8.0;
  static const _trayPad = 16.0;
  static const _trayGap = 6.0;

  double get boardCell => boardSide / 3;

  double get tabInset => boardCell * PuzzleCut.tabReach;

  double get dragBox => PuzzlePiecePainter.boxFor(boardCell);

  static _PuzzleLayout forStage(Size size, {required int pieceCount, int grid = 3}) {
    int columnsForTray(double cell, double maxHeight) {
      for (final cols in [1, 2]) {
        if (_trayFits(cell, pieceCount, cols, maxHeight)) {
          return cols;
        }
      }
      return 2;
    }

    double trayWidthFor(double cell, int columns) {
      final box = PuzzlePiecePainter.boxFor(cell);
      return columns * box + (columns - 1) * _trayGap + _trayPad;
    }

    var bestBoard = 0.0;
    var bestCell = 44.0;
    var bestTrayW = trayWidthFor(44, 2);
    var bestColumns = 2;

    for (var cell = 34.0; cell <= 76.0; cell += 1) {
      for (final cols in [1, 2]) {
        if (!_trayFits(cell, pieceCount, cols, size.height)) {
          continue;
        }
        final tw = trayWidthFor(cell, cols);
        final board = math.min(size.width - tw - _gap, size.height);
        if (board > bestBoard + 0.5) {
          bestBoard = board;
          bestCell = cell;
          bestTrayW = tw;
          bestColumns = cols;
        } else if ((board - bestBoard).abs() < 0.5 && tw < bestTrayW - 0.5) {
          bestBoard = board;
          bestCell = cell;
          bestTrayW = tw;
          bestColumns = cols;
        }
      }
    }

    if (bestBoard <= 0) {
      bestCell = 44;
      bestColumns = 2;
      bestTrayW = trayWidthFor(bestCell, bestColumns);
      bestBoard = math.max(
        math.min(size.width - bestTrayW - _gap, size.height),
        160,
      );
    }

    final boardCell = bestBoard / grid;
    final enlarged = math.min(boardCell, 76.0);
    if (enlarged > bestCell + 0.5) {
      final cols = columnsForTray(enlarged, size.height);
      final tw = trayWidthFor(enlarged, cols);
      if (size.width - tw - _gap >= bestBoard - 0.5) {
        bestCell = enlarged;
        bestTrayW = tw;
        bestColumns = cols;
      }
    }

    return _PuzzleLayout(
      boardSide: bestBoard,
      trayCell: bestCell,
      trayWidth: bestTrayW,
      trayColumns: bestColumns,
    );
  }

  static bool _trayFits(
    double cell,
    int pieceCount,
    int columns,
    double maxHeight,
  ) {
    final box = PuzzlePiecePainter.boxFor(cell);
    final rows = (pieceCount / columns).ceil();
    final needed = rows * box + (rows - 1) * _trayGap + _trayPad;
    return needed <= maxHeight + 0.5;
  }
}

/// A nine piece jigsaw of the same artwork the child sees elsewhere. Pieces
/// wait in a tray and are dragged into the board; only the matching socket
/// takes a piece, so a wrong drop is never punished with a wrong answer.
class PuzzleScreen extends StatefulWidget {
  const PuzzleScreen({
    super.key,
    required this.categoryId,
    this.promoCapture = false,
    this.promoPlacedCount = 0,
  });

  final String categoryId;
  final bool promoCapture;

  /// For store captures: show a puzzle partly solved (0 = fresh board).
  final int promoPlacedCount;

  @override
  State<PuzzleScreen> createState() => _PuzzleScreenState();
}

class _PuzzleScreenState extends State<PuzzleScreen> {
  static const _grid = 3;
  static const _pieceCount = _grid * _grid;

  /// Pixels the artwork is decoded at, matching the size it ships at.
  static const _decodeSize = 512;

  var _index = 0;
  var _showGuide = true;
  var _loadToken = 0;
  var _burstTick = 0;
  var _advancing = false;

  ui.Image? _image;
  PuzzleCut? _cut;
  final _placed = <int>{};
  var _tray = <int>[];
  int? _hover;
  Object? _error;

  bool get _solved => _placed.length == _pieceCount;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    PlayScreenAudio.stop();
    _image?.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final token = ++_loadToken;
    final itemId = GameCatalog.byId(widget.categoryId).items[_index].id;

    setState(() {
      _image?.dispose();
      _image = null;
      _cut = null;
      _error = null;
      _hover = null;
      _placed.clear();
      _tray = const [];
    });

    try {
      final image = await _decodeArtwork(itemId);
      if (!mounted || token != _loadToken) {
        image.dispose();
        return;
      }
      final placedCount = widget.promoPlacedCount.clamp(0, _pieceCount);
      final placed = <int>{
        for (var i = 0; i < placedCount; i++) i,
      };
      final tray = List<int>.generate(_pieceCount, (index) => index)
        ..removeWhere(placed.contains)
        ..shuffle();
      setState(() {
        _image = image;
        _cut = PuzzleCut.forItem(itemId, grid: _grid);
        _placed
          ..clear()
          ..addAll(placed);
        _tray = tray;
      });
    } catch (error) {
      if (!mounted || token != _loadToken) {
        return;
      }
      setState(() => _error = error);
    }
  }

  List<int> _shuffledTray() {
    return List<int>.generate(_pieceCount, (index) => index)..shuffle();
  }

  /// Same watercolor PNG as the shelf (transparent). Opaque backing is applied
  /// when pieces are painted, not here — rasterizing too early disposed the
  /// source before [Picture.toImage] finished and produced a black plate.
  Future<ui.Image> _decodeArtwork(String itemId) async {
    final product = WorldCatalog.productById(itemId);
    if (product != null) {
      return _decodeRaster(
        (await rootBundle.load(product.imageAsset)).buffer.asUint8List(),
      );
    }

    final artId = ProductPictogramBridge.gameArtId(itemId);
    return _decodeRaster(
      (await rootBundle.load('assets/images/items/$artId.webp'))
          .buffer
          .asUint8List(),
    );
  }

  Future<ui.Image> _decodeRaster(Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(
      bytes,
      targetWidth: _decodeSize,
      targetHeight: _decodeSize,
    );
    final frame = await codec.getNextFrame();
    codec.dispose();
    return frame.image;
  }

  Future<void> _place(int piece) async {
    final settings = SettingsScope.of(context).settings;
    setState(() {
      _placed.add(piece);
      _tray = [..._tray]..remove(piece);
      _hover = null;
    });
    await FeedbackService(settings).success();

    if (!_solved) {
      await AudioHub.instance.success(settings);
      return;
    }

    if (_advancing) {
      return;
    }
    setState(() {
      _burstTick += 1;
      _advancing = true;
    });
    final item = GameCatalog.byId(widget.categoryId).items[_index];
    await ProgressScope.maybeOf(context)?.collect(item.id);
    if (!mounted) {
      return;
    }
    final items = GameCatalog.byId(widget.categoryId).items;
    await VictoryFlow.celebrateAndContinue(
      context: context,
      finalRound: _index >= items.length - 1,
      onContinue: () async {
        if (!mounted) {
          return;
        }
        await _next();
        if (mounted) {
          setState(() => _advancing = false);
        }
      },
    );
    if (mounted) {
      setState(() => _advancing = false);
    }
  }

  Future<void> _missedDrop() async {
    if (!mounted) {
      return;
    }
    setState(() => _hover = null);
    await FeedbackService(SettingsScope.of(context).settings).gentleMiss();
  }

  void _restart() {
    AudioHub.instance.tap(SettingsScope.of(context).settings);
    setState(() {
      _placed.clear();
      _tray = _shuffledTray();
      _hover = null;
    });
  }

  Future<void> _next() async {
    final items = GameCatalog.byId(widget.categoryId).items;
    if (_index >= items.length - 1) {
      await ProgressScope.maybeOf(context)?.markMatch(widget.categoryId);
      if (mounted) {
        Navigator.of(context).pop();
      }
      return;
    }
    setState(() => _index += 1);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = SettingsScope.of(context).settings;
    final motion = AppMotion.fromSettings(settings);
    final category = GameCatalog.byId(widget.categoryId);

    final promo = widget.promoCapture;

    return PlayStage(
      pictureOnly: true,
      promoCapture: promo,
      backdrop: WorldPlayChrome.backdrop(
        context,
        category.id,
        playMode: PlayMode.puzzle,
      ),
      overlay: [
        if (_burstTick > 0)
          CelebrationBurst(
            key: ValueKey(_burstTick),
            motion: motion,
            big: true,
          ),
      ],
      leading: promo ? null : const StageBackButton(),
      actions: promo
          ? const []
          : [
              StageButton(
                tooltip: LearnCopy.of(context, 'puzzleGuide'),
                icon: _showGuide
                    ? Icons.lightbulb_rounded
                    : Icons.lightbulb_outline_rounded,
                onPressed: () {
                  AudioHub.instance.tap(settings);
                  setState(() => _showGuide = !_showGuide);
                },
              ),
              StageButton(
                tooltip: l10n.restart,
                icon: Icons.refresh_rounded,
                onPressed: _restart,
              ),
            ],
      child: LayoutBuilder(
        builder: (context, constraints) {
          final layout = _PuzzleLayout.forStage(
            Size(constraints.maxWidth, constraints.maxHeight),
            pieceCount: _pieceCount,
            grid: _grid,
          );
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Center(
                  child: SizedBox(
                    width: layout.boardSide,
                    height: layout.boardSide,
                    child: _buildBoard(layout),
                  ),
                ),
              ),
              SizedBox(width: _PuzzleLayout._gap),
              SizedBox(
                width: layout.trayWidth,
                height: constraints.maxHeight,
                child: _buildTray(layout),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBoard(_PuzzleLayout layout) {
    if (_error != null) {
      return Center(
        child: Text(
          LearnCopy.of(context, 'puzzleMissing'),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(color: AppColors.mutedInk),
        ),
      );
    }

    final image = _image;
    final cut = _cut;
    if (image == null || cut == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final category = GameCatalog.byId(widget.categoryId);

    final inset = layout.tabInset.clamp(6.0, 22.0);

    return DecoratedBox(
      decoration: AppSurfaces.pictureFrame(
        tint: category.themeColor,
        outerRadius: inset + 12,
      ),
      child: Padding(
        padding: EdgeInsets.all(inset),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(
              painter: PuzzleBoardPainter(
                image: image,
                cut: cut,
                placed: _placed,
                showGuide: _showGuide,
                highlight: _hover,
                boardTint: category.themeColor,
              ),
            ),
            Column(
              children: [
                for (var row = 0; row < _grid; row++)
                  Expanded(
                    child: Row(
                      children: [
                        for (var col = 0; col < _grid; col++)
                          Expanded(child: _buildSocket(row * _grid + col)),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocket(int index) {
    if (_placed.contains(index)) {
      return const SizedBox.expand();
    }
    return DragTarget<int>(
      // Only the matching socket opens up, which turns a wrong drop into a
      // harmless "try again" instead of a mistake.
      onWillAcceptWithDetails: (details) => details.data == index,
      onMove: (_) {
        if (_hover != index) {
          setState(() => _hover = index);
        }
      },
      onLeave: (_) {
        if (_hover == index) {
          setState(() => _hover = null);
        }
      },
      onAcceptWithDetails: (details) => _place(details.data),
      builder: (context, candidate, rejected) => const SizedBox.expand(),
    );
  }

  /// The loose pieces, stacked down the side of the board like a column of
  /// blocks waiting to be picked up. On a phone one column cannot hold all
  /// nine, so the tray widens to two rather than hiding pieces off-screen.
  Widget _buildTray(_PuzzleLayout layout) {
    final image = _image;
    final cut = _cut;
    final cell = layout.trayCell;
    const gap = _PuzzleLayout._trayGap;
    final box = PuzzlePiecePainter.boxFor(cell);
    final columns = layout.trayColumns;

    if (image == null || cut == null) {
      return SizedBox(width: layout.trayWidth);
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.72),
          width: 1.5,
        ),
      ),
      child: _tray.isEmpty
          ? Center(
              child: RotatedBox(
                quarterTurns: 3,
                child: Text(
                  LearnCopy.of(context, 'puzzleSolved'),
                  maxLines: 1,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: gap,
                crossAxisSpacing: gap,
              ),
              itemCount: _tray.length,
              itemBuilder: (context, position) => _buildTrayPiece(
                image,
                cut,
                _tray[position],
                box,
                layout,
              ),
            ),
    );
  }

  Widget _buildTrayPiece(
    ui.Image image,
    PuzzleCut cut,
    int piece,
    double box,
    _PuzzleLayout layout,
  ) {
    final painter = PuzzlePiecePainter(
      image: image,
      cut: cut,
      row: piece ~/ _grid,
      col: piece % _grid,
    );
    return Draggable<int>(
      data: piece,
      // Horizontal drags lift a piece towards the board while vertical ones
      // still scroll the tray underneath.
      affinity: Axis.horizontal,
      onDragEnd: (details) {
        if (!details.wasAccepted) {
          _missedDrop();
        }
      },
      feedback: SizedBox(
        width: layout.dragBox,
        height: layout.dragBox,
        child: CustomPaint(painter: painter),
      ),
      childWhenDragging: Opacity(
        opacity: 0.25,
        child: SizedBox(
          width: box,
          height: box,
          child: CustomPaint(painter: painter),
        ),
      ),
      child: Semantics(
        label: LearnCopy.of(context, 'puzzlePiece'),
        child: SizedBox(
          width: box,
          height: box,
          child: CustomPaint(painter: painter),
        ),
      ),
    );
  }
}
