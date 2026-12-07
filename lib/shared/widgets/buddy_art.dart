import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../domain/models/mimi_mood.dart';
import '../../domain/models/play_mode.dart';

/// Hand-drawn host for one play mode.
///
/// Catalogue animals were too easy to mix up with the pictures inside a world.
/// These five are mascots: glasses on the owl, headphones on the elephant, a
/// puzzle shell on the turtle. A child can pick a game by the face alone.
class BuddyArt extends CustomPainter {
  const BuddyArt({required this.mode, required this.mood, required this.t});

  final PlayMode mode;
  final MimiMood mood;
  final double t;

  bool get _asleep => mood == MimiMood.sleeping;

  bool get _party => mood == MimiMood.celebrating;

  bool get _blink {
    if (_asleep) {
      return true;
    }
    if (_party) {
      return false;
    }
    return (t % 1.0) > 0.88;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide;
    canvas.save();
    canvas.translate(size.width / 2, size.height * 0.54);
    canvas.scale(s / 100);
    switch (mode) {
      case PlayMode.explore:
        _otto(canvas);
      case PlayMode.match:
        _momo(canvas);
      case PlayMode.listen:
        _ella(canvas);
      case PlayMode.color:
        _lulu(canvas);
      case PlayMode.puzzle:
        _tino(canvas);
    }
    canvas.restore();
  }

  /// Otto the owl: Explore. Still, watchful, a tiny book under one wing.
  void _otto(Canvas canvas) {
    _oval(canvas, const Offset(0, 10), 28, 26, const Color(0xFFC48A4A));
    _oval(canvas, const Offset(0, 14), 18, 16, const Color(0xFFF6E2C4));
    _tuft(canvas, -18, -28, -1);
    _tuft(canvas, 18, -28, 1);
    _oval(canvas, const Offset(0, -8), 26, 24, const Color(0xFFC48A4A));
    _circle(canvas, const Offset(-10, -10), 11, const Color(0xFFFFF8EE));
    _circle(canvas, const Offset(10, -10), 11, const Color(0xFFFFF8EE));
    _ring(canvas, const Offset(-10, -10), 12, const Color(0xFFE6C25A), 2.2);
    _ring(canvas, const Offset(10, -10), 12, const Color(0xFFE6C25A), 2.2);
    canvas.drawLine(
      const Offset(-1, -10),
      const Offset(1, -10),
      Paint()
        ..color = const Color(0xFFE6C25A)
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round,
    );
    _eyes(canvas, const Offset(-10, -10), const Offset(10, -10), 3.6);
    _beak(canvas);
    _book(canvas, const Offset(18, 18));
  }

  /// Momo the monkey: Match. Busy grin, two little cards to pair.
  void _momo(Canvas canvas) {
    _circle(canvas, const Offset(-22, -16), 10, const Color(0xFF8B5A3C));
    _circle(canvas, const Offset(22, -16), 10, const Color(0xFF8B5A3C));
    _circle(canvas, const Offset(-22, -16), 6, const Color(0xFFE8B896));
    _circle(canvas, const Offset(22, -16), 6, const Color(0xFFE8B896));
    _oval(canvas, const Offset(0, 14), 20, 18, const Color(0xFF8B5A3C));
    _circle(canvas, Offset.zero, 24, const Color(0xFF8B5A3C));
    _oval(canvas, const Offset(0, 4), 16, 14, const Color(0xFFE8B896));
    _eyes(canvas, const Offset(-8, -6), const Offset(8, -6), 3.4);
    _blush(canvas, const Offset(-14, 2));
    _blush(canvas, const Offset(14, 2));
    _smile(canvas, const Offset(0, 8), 7);
    _card(canvas, const Offset(-16, 24), const Color(0xFFF0A8C4));
    _card(canvas, const Offset(10, 26), const Color(0xFFB7E3D0));
  }

  /// Ella the elephant: Listen. Big ears, gold headphones.
  void _ella(Canvas canvas) {
    _oval(canvas, const Offset(-30, -2), 16, 22, const Color(0xFFE8B4D0));
    _oval(canvas, const Offset(30, -2), 16, 22, const Color(0xFFE8B4D0));
    _oval(canvas, const Offset(-30, -2), 10, 15, const Color(0xFFF6D4E6));
    _oval(canvas, const Offset(30, -2), 10, 15, const Color(0xFFF6D4E6));
    _oval(canvas, const Offset(0, 12), 26, 22, const Color(0xFFE8B4D0));
    _circle(canvas, const Offset(0, -6), 22, const Color(0xFFE8B4D0));
    _phones(canvas);
    _eyes(canvas, const Offset(-8, -10), const Offset(8, -10), 3.2);
    _blush(canvas, const Offset(-14, -2));
    _blush(canvas, const Offset(14, -2));
    _smile(canvas, const Offset(0, -1), 6);
    final trunk = Path()
      ..moveTo(-4, 6)
      ..cubicTo(-18, 18, 4, 28, 10, 22);
    canvas.drawPath(
      trunk,
      Paint()
        ..color = const Color(0xFFD89BBA)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round,
    );
  }

  /// Lulu the butterfly: Color. Paintbrush antennae, stained-glass wings.
  void _lulu(Canvas canvas) {
    final flap = 1 - math.sin(t * math.pi * 2).abs() * 0.28;
    canvas.save();
    canvas.scale(flap, 1);
    _wing(canvas, -1, const Color(0xFFF0A8C4), const Color(0xFFF6E7A8));
    _wing(canvas, 1, const Color(0xFFB7E3D0), const Color(0xFFBFDFF0));
    canvas.restore();
    _oval(canvas, const Offset(0, 6), 7, 16, const Color(0xFF7A5A3A));
    _circle(canvas, const Offset(0, -10), 9, const Color(0xFF8B6A44));
    _antenna(canvas, -1, const Color(0xFFF0A8C4));
    _antenna(canvas, 1, const Color(0xFF7DC8C2));
    _eyes(canvas, const Offset(-3.5, -11), const Offset(3.5, -11), 2.2);
    _smile(canvas, const Offset(0, -6), 3.4);
  }

  /// Tino the turtle: Puzzle. A shell of four coloured pieces, unhurried.
  void _tino(Canvas canvas) {
    _stump(canvas, const Offset(-16, 22));
    _stump(canvas, const Offset(16, 22));
    _stump(canvas, const Offset(-20, 10));
    _stump(canvas, const Offset(20, 10));
    _oval(canvas, const Offset(0, 8), 30, 20, const Color(0xFF6FAF7A));
    _shellPiece(canvas, -1, -1, const Color(0xFF8FCB9B));
    _shellPiece(canvas, 1, -1, const Color(0xFF89B8E0));
    _shellPiece(canvas, -1, 1, const Color(0xFFF0D56A));
    _shellPiece(canvas, 1, 1, const Color(0xFFF0A8C4));
    _circle(canvas, const Offset(0, -16), 13, const Color(0xFFB7D989));
    _eyes(canvas, const Offset(-5, -18), const Offset(5, -18), 2.8);
    _smile(canvas, const Offset(0, -12), 5);
  }

  void _tuft(Canvas canvas, double x, double y, double dir) {
    final path = Path()
      ..moveTo(x, y + 12)
      ..quadraticBezierTo(x + dir * 8, y - 4, x + dir * 2, y + 14)
      ..close();
    canvas.drawPath(path, Paint()..color = const Color(0xFFB0753A));
  }

  void _beak(Canvas canvas) {
    final path = Path()
      ..moveTo(0, -4)
      ..lineTo(-5, 2)
      ..lineTo(5, 2)
      ..close();
    canvas.drawPath(path, Paint()..color = const Color(0xFFF0A56B));
  }

  void _book(Canvas canvas, Offset at) {
    final rect = Rect.fromCenter(center: at, width: 14, height: 10);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(2)),
      Paint()..color = const Color(0xFF5D7AA3),
    );
    canvas.drawLine(
      Offset(at.dx, at.dy - 5),
      Offset(at.dx, at.dy + 5),
      Paint()
        ..color = const Color(0xFFFFF8EE)
        ..strokeWidth = 1.4,
    );
  }

  void _card(Canvas canvas, Offset at, Color color) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(at.dx, at.dy, 12, 16),
        const Radius.circular(3),
      ),
      Paint()..color = color,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(at.dx + 2, at.dy + 3, 8, 6),
        const Radius.circular(1.5),
      ),
      Paint()..color = const Color(0xFFFFF8EE),
    );
  }

  void _phones(Canvas canvas) {
    canvas.drawArc(
      const Rect.fromLTWH(-16, -28, 32, 20),
      math.pi,
      math.pi,
      false,
      Paint()
        ..color = const Color(0xFFE6C25A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.4
        ..strokeCap = StrokeCap.round,
    );
    _oval(canvas, const Offset(-18, -10), 6, 8, const Color(0xFFE6C25A));
    _oval(canvas, const Offset(18, -10), 6, 8, const Color(0xFFE6C25A));
  }

  void _wing(Canvas canvas, double dir, Color outer, Color inner) {
    final path = Path()
      ..moveTo(0, -6)
      ..cubicTo(dir * 18, -34, dir * 44, -18, dir * 34, 4)
      ..cubicTo(dir * 38, 22, dir * 16, 28, 0, 10)
      ..close();
    canvas.drawPath(path, Paint()..color = outer);
    canvas.save();
    canvas.scale(0.55, 0.55);
    canvas.translate(dir * 10, -2);
    canvas.drawPath(path, Paint()..color = inner);
    canvas.restore();
  }

  void _antenna(Canvas canvas, double dir, Color tip) {
    final paint = Paint()
      ..color = const Color(0xFF7A5A3A)
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(0, -16), Offset(dir * 10, -28), paint);
    _circle(canvas, Offset(dir * 10, -28), 3.2, tip);
  }

  void _shellPiece(Canvas canvas, double dx, double dy, Color color) {
    final path = Path()
      ..moveTo(0, 8)
      ..lineTo(dx * 22, 8)
      ..lineTo(dx * 18, 8 + dy * 16)
      ..lineTo(0, 8 + dy * 14)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  void _stump(Canvas canvas, Offset at) {
    _oval(canvas, at, 7, 5, const Color(0xFF8FCB9B));
  }

  void _eyes(Canvas canvas, Offset left, Offset right, double r) {
    if (_blink) {
      final lid = Paint()
        ..color = const Color(0xFF4A3F4A)
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(left.translate(-r, 0), left.translate(r, 0), lid);
      canvas.drawLine(right.translate(-r, 0), right.translate(r, 0), lid);
      return;
    }
    if (_party) {
      _arcSmile(canvas, left, r);
      _arcSmile(canvas, right, r);
      return;
    }
    _circle(canvas, left, r + 1.6, Colors.white);
    _circle(canvas, right, r + 1.6, Colors.white);
    _circle(canvas, left.translate(0.6, 0.4), r, const Color(0xFF3A2E3A));
    _circle(canvas, right.translate(0.6, 0.4), r, const Color(0xFF3A2E3A));
    _circle(canvas, left.translate(-0.8, -0.8), r * 0.35, Colors.white);
    _circle(canvas, right.translate(-0.8, -0.8), r * 0.35, Colors.white);
  }

  void _arcSmile(Canvas canvas, Offset at, double r) {
    canvas.drawArc(
      Rect.fromCircle(center: at, radius: r),
      0.2,
      math.pi - 0.4,
      false,
      Paint()
        ..color = const Color(0xFF4A3F4A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
  }

  void _smile(Canvas canvas, Offset at, double w) {
    final happy =
        _party || mood == MimiMood.happy || mood == MimiMood.encouraging;
    canvas.drawArc(
      Rect.fromCenter(center: at, width: w * 2, height: happy ? w * 1.4 : w),
      0.15,
      math.pi - 0.3,
      false,
      Paint()
        ..color = const Color(0xFF4A3F4A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
  }

  void _blush(Canvas canvas, Offset at) {
    _oval(canvas, at, 4, 2.4, const Color(0x66F0A8C4));
  }

  void _circle(Canvas canvas, Offset at, double r, Color color) {
    canvas.drawCircle(at, r, Paint()..color = color);
  }

  void _oval(Canvas canvas, Offset at, double rx, double ry, Color color) {
    canvas.drawOval(
      Rect.fromCenter(center: at, width: rx * 2, height: ry * 2),
      Paint()..color = color,
    );
  }

  void _ring(Canvas canvas, Offset at, double r, Color color, double width) {
    canvas.drawCircle(
      at,
      r,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = width,
    );
  }

  @override
  bool shouldRepaint(covariant BuddyArt oldDelegate) {
    return oldDelegate.mode != mode ||
        oldDelegate.mood != mood ||
        oldDelegate.t != t;
  }
}
