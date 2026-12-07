import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../world/data/product_pictogram_bridge.dart';

/// Colouring data for one picture, built offline by `tool/make_coloring_art.py`.
///
/// The generator packs four maps into a single opaque RGBA image so one decode
/// gives us everything: the region id each pixel belongs to, how dark the
/// printed outline is, and the brightness of the original artwork. The
/// brightness is what keeps a poured flat colour looking like the soft
/// watercolour it came from instead of a plastic cartoon fill.
@immutable
class ColoringPage {
  const ColoringPage({
    required this.itemId,
    required this.size,
    required this.regionIds,
    required this.outline,
    required this.shade,
    required this.regionCount,
    required this.trueColors,
    required this.regionShade,
    required this.paperRegion,
    required this.regionPixelCounts,
    required this.totalPixels,
  });

  final String itemId;

  /// Width and height of every map; the artwork is always square.
  final int size;

  /// Region id per pixel, always between 1 and [regionCount].
  final Uint8List regionIds;

  /// Printed outline strength per pixel, 0 = paper, 255 = full ink.
  final Uint8List outline;

  /// Brightness of the original artwork per pixel.
  final Uint8List shade;

  final int regionCount;

  /// The colour the illustrator used, per region. Index 0 is unused.
  final List<Color> trueColors;

  /// Average [shade] per region, used to normalise the shading so a poured
  /// colour is reproduced exactly at the region's average brightness.
  final Uint8List regionShade;

  /// Background region around the figure.
  final int paperRegion;

  /// How many pixels belong to each region. Index 0 is unused.
  final Uint32List regionPixelCounts;

  /// Every pixel on the page, background included.
  final int totalPixels;

  /// Region under a point given in fractions of the canvas, or 0 when outside.
  int regionAtFraction(double fx, double fy) {
    if (fx < 0 || fy < 0 || fx >= 1 || fy >= 1) {
      return 0;
    }
    final x = (fx * size).floor().clamp(0, size - 1);
    final y = (fy * size).floor().clamp(0, size - 1);
    return regionIds[y * size + x];
  }

  /// The distinct colours of this picture, brightest last, for the palette.
  List<Color> suggestedPalette() {
    final seen = <int>{};
    final result = <Color>[];
    for (var region = 1; region <= regionCount; region++) {
      final colour = trueColors[region];
      // Round to 5 bits per channel so near identical shades collapse.
      final key =
          (colour.r * 255).round() >> 3 << 10 |
          (colour.g * 255).round() >> 3 << 5 |
          (colour.b * 255).round() >> 3;
      if (seen.add(key)) {
        result.add(colour);
      }
    }
    return result;
  }
}

/// Loads and caches the packed colouring data.
abstract final class ColoringLibrary {
  static const _directory = 'assets/images/coloring';
  static const _maxCached = 4;

  static Future<Map<String, _PaletteEntry>>? _palettes;
  static final _cache = <String, ColoringPage>{};
  static final _order = <String>[];

  static String _artId(String itemId) => ProductPictogramBridge.gameArtId(itemId);

  /// True when [itemId] has colouring data available.
  static Future<bool> exists(String itemId) async {
    final palettes = await _loadPalettes();
    return palettes.containsKey(_artId(itemId));
  }

  static Future<ColoringPage> load(String itemId) async {
    final artId = _artId(itemId);
    final cached = _cache[artId];
    if (cached != null) {
      return cached;
    }

    final palettes = await _loadPalettes();
    final entry = palettes[artId];
    if (entry == null) {
      throw StateError('No colouring data for "$itemId"');
    }

    final bytes = await rootBundle.load('$_directory/$artId.webp');
    final page = await _decode(artId, bytes.buffer.asUint8List(), entry);

    _cache[artId] = page;
    _order.add(artId);
    while (_order.length > _maxCached) {
      _cache.remove(_order.removeAt(0));
    }
    return page;
  }

  static Future<Map<String, _PaletteEntry>> _loadPalettes() {
    return _palettes ??= rootBundle
        .loadString('$_directory/palettes.json')
        .then((raw) {
          final decoded = jsonDecode(raw) as Map<String, Object?>;
          return decoded.map(
            (key, value) => MapEntry(
              key,
              _PaletteEntry.fromJson(value as Map<String, Object?>),
            ),
          );
        });
  }

  static Future<ColoringPage> _decode(
    String itemId,
    Uint8List encoded,
    _PaletteEntry entry,
  ) async {
    final codec = await ui.instantiateImageCodec(encoded);
    final frame = await codec.getNextFrame();
    final image = frame.image;
    final raw = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    final size = image.width;
    image.dispose();
    codec.dispose();

    if (raw == null) {
      throw StateError('Could not read colouring data for "$itemId"');
    }

    final pixels = raw.buffer.asUint8List();
    final count = size * size;
    final regions = Uint8List(count);
    final outline = Uint8List(count);
    final shade = Uint8List(count);
    final regionCount = entry.colors.length;

    for (var index = 0; index < count; index++) {
      final offset = index * 4;
      final region = pixels[offset];
      // Guard against a decoder that nudges the byte values: an out of range
      // id would otherwise index past the palette.
      regions[index] = region < 1
          ? 1
          : region > regionCount
          ? regionCount
          : region;
      outline[index] = pixels[offset + 1];
      shade[index] = pixels[offset + 2];
    }

    final paperRegion = _detectPaperRegion(regions, size, regionCount);
    final regionPixelCounts = Uint32List(regionCount + 1);
    for (final region in regions) {
      regionPixelCounts[region]++;
    }
    return ColoringPage(
      itemId: itemId,
      size: size,
      regionIds: regions,
      outline: outline,
      shade: shade,
      regionCount: regionCount,
      trueColors: [const Color(0xFFFFFFFF), ...entry.colors],
      regionShade: Uint8List.fromList([128, ...entry.shades]),
      paperRegion: paperRegion,
      regionPixelCounts: regionPixelCounts,
      totalPixels: count,
    );
  }
}

int _detectPaperRegion(Uint8List regions, int size, int regionCount) {
  final votes = Uint32List(regionCount + 1);
  final last = size - 1;
  for (var x = 0; x < size; x++) {
    votes[regions[x]]++;
    votes[regions[last * size + x]]++;
  }
  for (var y = 0; y < size; y++) {
    votes[regions[y * size]]++;
    votes[regions[y * size + last]]++;
  }
  var best = 1;
  var bestVotes = 0;
  for (var region = 1; region <= regionCount; region++) {
    if (votes[region] > bestVotes) {
      bestVotes = votes[region];
      best = region;
    }
  }
  return best;
}

@immutable
class _PaletteEntry {
  const _PaletteEntry({required this.colors, required this.shades});

  final List<Color> colors;
  final List<int> shades;

  factory _PaletteEntry.fromJson(Map<String, Object?> json) {
    final colors = (json['colors'] as List<Object?>? ?? const [])
        .map((value) {
          final hex = int.parse((value as String).substring(1), radix: 16);
          return Color(0xFF000000 | hex);
        })
        .toList(growable: false);
    final shades = (json['shades'] as List<Object?>? ?? const [])
        .map((value) => (value as num).toInt().clamp(1, 255))
        .toList(growable: false);
    return _PaletteEntry(
      colors: colors,
      shades: shades.length == colors.length
          ? shades
          : List<int>.filled(colors.length, 128),
    );
  }
}
