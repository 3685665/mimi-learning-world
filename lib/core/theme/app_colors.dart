import 'package:flutter/material.dart';

abstract final class AppColors {
  static const cream = Color(0xFFFFF3E8);
  static const creamDeep = Color(0xFFF3DCC8);
  static const blush = Color(0xFFF2B4C9);
  static const lavender = Color(0xFFCDB6EE);
  static const mint = Color(0xFF9FDCC4);
  static const babyBlue = Color(0xFFA9D6EE);
  static const peach = Color(0xFFF4B89A);
  static const softYellow = Color(0xFFF3DC86);
  static const ink = Color(0xFF3D323C);
  static const mutedInk = Color(0xFF6E5E69);
  static const card = Color(0xFFFFFCF8);
  static const white = Color(0xFFFFFFF8);

  // Semantic colours — one meaning each, used the same way on every screen.

  /// Earned stars and reward sparkle.
  static const star = Color(0xFFF2C94C);
  static const starEmpty = Color(0xFFE2D4C4);

  /// Positive feedback (correct, collected, done).
  static const success = Color(0xFF7FCB9F);

  /// The one green "go" button (START, play again).
  static const go = Color(0xFF7ED957);
  static const goDeep = Color(0xFF3B8A22);

  /// Something a sticker opens (progression lock).
  static const lock = Color(0xFF9A8E95);

  /// Something a grown-up opens (premium key).
  static const premium = Color(0xFFB07A18);
  static const premiumSoft = Color(0xFFFFF1CF);

  /// Wood tones for market shelves and signs.
  static const wood = Color(0xFFC9956A);
  static const woodDeep = Color(0xFF8B6447);

  static const colorSwatches = <String, Color>{
    'colorRed': Color(0xFFE58B8B),
    'colorBlue': Color(0xFF89B8E0),
    'colorYellow': Color(0xFFF0D56A),
    'colorGreen': Color(0xFF8FCB9B),
    'colorOrange': Color(0xFFF0A56B),
    'colorPurple': Color(0xFFB79AD4),
    'colorPink': Color(0xFFF0A8C4),
    'colorBrown': Color(0xFFC4A484),
    'colorBlack': Color(0xFF5C5560),
    'colorWhite': Color(0xFFF7F3EE),
    'colorGray': Color(0xFFB7B2B8),
    'colorTurquoise': Color(0xFF7DC8C2),
    'colorPeach': Color(0xFFF3B89A),
    'colorGold': Color(0xFFE6C25A),
    'colorNavy': Color(0xFF5D7AA3),
  };
}
