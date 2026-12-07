import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_motion.dart';
import 'world_scene_motifs.dart';

class WorldScene extends StatelessWidget {
  const WorldScene({
    super.key,
    required this.categoryId,
    required this.motion,
    this.eventId,
    this.opacity = 1,
  });

  final String categoryId;
  final AppMotion motion;
  final String? eventId;

  /// Fades the scene when layered on textured play backdrops (e.g. match wood).
  final double opacity;

  @override
  Widget build(BuildContext context) {
    final scene = IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          CustomPaint(painter: _ScenePainter(categoryId: categoryId)),
          if (eventId != null && motion.showParticles)
            _SceneEvent(itemId: eventId!, motion: motion),
        ],
      ),
    );
    if (opacity >= 1) {
      return scene;
    }
    return Opacity(opacity: opacity.clamp(0, 1), child: scene);
  }
}

class _SceneEvent extends StatefulWidget {
  const _SceneEvent({required this.itemId, required this.motion});

  final String itemId;
  final AppMotion motion;

  @override
  State<_SceneEvent> createState() => _SceneEventState();
}

class _SceneEventState extends State<_SceneEvent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    if (!widget.motion.isQuiet) {
      _controller.forward();
    } else {
      _controller.value = 1;
    }
  }

  @override
  void didUpdateWidget(covariant _SceneEvent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.itemId != widget.itemId) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: _EventPainter(itemId: widget.itemId, t: _controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class _ScenePainter extends CustomPainter {
  const _ScenePainter({required this.categoryId});

  final String categoryId;

  static void _careScene(Canvas canvas, Size size) {
    WorldSceneMotifs.room(canvas, size, const Color(0xFFC8E8E0));
    WorldSceneMotifs.cloud(
      canvas,
      Offset(size.width * 0.68, size.height * 0.14),
      20,
    );
  }

  static final _drawers = <String, void Function(Canvas canvas, Size size)>{
    'colors': (c, s) {
      WorldSceneMotifs.rainbow(c, s);
      WorldSceneMotifs.hills(c, s, AppColors.blush, AppColors.lavender);
    },
    'shapes': (c, s) {
      WorldSceneMotifs.shapeFloaters(c, s);
      WorldSceneMotifs.hills(c, s, AppColors.lavender, const Color(0xFFE0C8F0));
    },
    'professions': (c, s) {
      WorldSceneMotifs.townSkyline(c, s);
      WorldSceneMotifs.road(c, s);
    },
    'fruits': (c, s) => WorldSceneMotifs.orchard(c, s),
    'vegetables': (c, s) {
      WorldSceneMotifs.gardenRows(c, s);
      WorldSceneMotifs.sun(c, s, const Offset(0.86, 0.11));
    },
    'animals': (c, s) {
      WorldSceneMotifs.hills(c, s, const Color(0xFF8FCB9B), const Color(0xFFB7E3D0));
      WorldSceneMotifs.sun(c, s, const Offset(0.84, 0.12));
    },
    'living_room': (c, s) {
      WorldSceneMotifs.room(c, s, const Color(0xFFE8D5C4));
    },
    'toys': (c, s) {
      WorldSceneMotifs.playmat(c, s, const Color(0xFFE8C6F0));
      WorldSceneMotifs.room(c, s, const Color(0xFFF0A8C4));
    },
    'emotions': (c, s) => WorldSceneMotifs.heartClouds(c, s),
    'body': (c, s) => WorldSceneMotifs.room(c, s, const Color(0xFFE8D5C4)),
    'clothes': (c, s) => WorldSceneMotifs.room(c, s, const Color(0xFFC5D4F0)),
    'care': _careScene,
    'household': (c, s) =>
        WorldSceneMotifs.counter(c, s, const Color(0xFFE8D4B8), const Color(0xFFF7F3EE)),
    'meals': (c, s) =>
        WorldSceneMotifs.counter(c, s, const Color(0xFFF6D4A8), const Color(0xFFF7C8B0)),
    'people': (c, s) => WorldSceneMotifs.socialCircle(c, s),
    'places': (c, s) {
      WorldSceneMotifs.hills(c, s, const Color(0xFF8FCB9B), const Color(0xFFC8DCC8));
      WorldSceneMotifs.sun(c, s, const Offset(0.84, 0.12));
    },
    'weather': (c, s) {
      WorldSceneMotifs.skyBand(c, s, const Color(0xFF89B8E0));
      WorldSceneMotifs.cloud(c, Offset(s.width * 0.22, s.height * 0.12), 34);
      WorldSceneMotifs.cloud(c, Offset(s.width * 0.62, s.height * 0.08), 28);
    },
    'actions': (c, s) => WorldSceneMotifs.sportsField(c, s),
    'numbers': (c, s) => WorldSceneMotifs.chalkboard(c, s),
    'alphabet': (c, s) => WorldSceneMotifs.alphabetBlocks(c, s),
    'insects': (c, s) {
      WorldSceneMotifs.grassTufts(c, s);
      WorldSceneMotifs.sun(c, s, const Offset(0.9, 0.1));
    },
    'sea': (c, s) =>
        WorldSceneMotifs.ocean(c, s, const Color(0xFF8EC8E8), const Color(0xFFBFDFF0)),
    'flowers': (c, s) => WorldSceneMotifs.flowerField(c, s),
    'instruments': (c, s) {
      WorldSceneMotifs.stage(c, s, const Color(0xFFD9C7F0));
      WorldSceneMotifs.musicStaff(c, s);
    },
    'space': (c, s) => WorldSceneMotifs.starfield(c, s),
    'dinosaurs': (c, s) => WorldSceneMotifs.jungle(c, s),
    'sports': (c, s) => WorldSceneMotifs.sportsField(c, s),
    'schoolItems': (c, s) => WorldSceneMotifs.chalkboard(c, s),
    'seasons': (c, s) => WorldSceneMotifs.seasonTrees(c, s),
    'desserts': (c, s) =>
        WorldSceneMotifs.counter(c, s, const Color(0xFFF5C6D8), const Color(0xFFF6D4A8)),
    'rooms': (c, s) => WorldSceneMotifs.room(c, s, const Color(0xFFF4C6D7)),
    'appliances': (c, s) =>
        WorldSceneMotifs.counter(c, s, const Color(0xFFC8DCC8), const Color(0xFFE8D4B8)),
    'garden': (c, s) => WorldSceneMotifs.picketFence(c, s),
    'pets': (c, s) => WorldSceneMotifs.petCozy(c, s),
    'utensils': (c, s) =>
        WorldSceneMotifs.counter(c, s, const Color(0xFFF6D4A8), const Color(0xFFE8D4B8)),
    'routines': (c, s) => WorldSceneMotifs.windowSunrise(c, s),
    'social': (c, s) => WorldSceneMotifs.socialCircle(c, s),
    'time': (c, s) => WorldSceneMotifs.clockSky(c, s),
    'traffic': (c, s) {
      WorldSceneMotifs.road(c, s);
      WorldSceneMotifs.townSkyline(c, s);
    },
    'cleaning': (c, s) => WorldSceneMotifs.sparkleFloor(c, s),
    'schoolDay': (c, s) {
      WorldSceneMotifs.chalkboard(c, s);
      WorldSceneMotifs.road(c, s);
    },
  };

  @override
  void paint(Canvas canvas, Size size) {
    final draw = _drawers[categoryId];
    if (draw != null) {
      draw(canvas, size);
      return;
    }
    WorldSceneMotifs.hills(canvas, size, AppColors.blush, AppColors.lavender);
  }

  @override
  bool shouldRepaint(covariant _ScenePainter oldDelegate) =>
      oldDelegate.categoryId != categoryId;
}

class _EventPainter extends CustomPainter {
  const _EventPainter({required this.itemId, required this.t});

  final String itemId;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final fade = (1 - t).clamp(0.0, 1.0);
    if (itemId.contains('Rain') ||
        itemId.contains('Storm') ||
        itemId == 'weatherUmbrella' ||
        itemId == 'clothRaincoat') {
      final paint = Paint()..color = const Color(0x6689B8E0);
      for (var i = 0; i < 12; i++) {
        final x = size.width * ((i * 0.08 + t * 0.1) % 1);
        final y = size.height * (0.08 + ((t + i * 0.07) % 0.4));
        canvas.drawLine(Offset(x, y), Offset(x + 4, y + 10), paint);
      }
      return;
    }
    if (itemId.contains('Lion') ||
        itemId.contains('Train') ||
        itemId.contains('Airplane')) {
      canvas.drawCircle(
        Offset(size.width * 0.5, size.height * 0.28),
        18 + t * 22,
        Paint()..color = const Color(0x33E6C25A).withValues(alpha: 0.22 * fade),
      );
    }
    final origin = Offset(size.width * 0.5, size.height * 0.34);
    for (var i = 0; i < 8; i++) {
      final angle = (i / 8) * math.pi * 2 + t;
      final p =
          origin +
          Offset(math.cos(angle) * 40 * t, math.sin(angle) * 28 * t);
      canvas.drawCircle(
        p,
        4 * fade,
        Paint()..color = const Color(0xAAF0A8C4).withValues(alpha: 0.7 * fade),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _EventPainter oldDelegate) =>
      oldDelegate.t != t || oldDelegate.itemId != itemId;
}
