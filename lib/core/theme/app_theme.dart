import 'package:flutter/material.dart';



import 'app_colors.dart';

import 'play_typography.dart';



abstract final class AppTheme {

  static const fontFamily = 'Fredoka';



  static ThemeData light() {

    final base = ThemeData(

      useMaterial3: true,

      brightness: Brightness.light,

      fontFamily: fontFamily,

      colorScheme: ColorScheme.fromSeed(

        seedColor: AppColors.lavender,

        brightness: Brightness.light,

        surface: AppColors.cream,

        primary: const Color(0xFF7E6BB8),

        secondary: const Color(0xFF5EAE96),

        tertiary: const Color(0xFFE08AA0),

      ),

      scaffoldBackgroundColor: AppColors.cream,

    );



    TextStyle face(

      TextStyle? style, {

      required double fontSize,

      FontWeight weight = FontWeight.w600,

      double height = 1.28,

      double letterSpacing = 0.1,

    }) {

      return (style ?? const TextStyle()).copyWith(

        fontFamily: fontFamily,

        fontSize: fontSize,

        fontWeight: weight,

        color: AppColors.ink,

        height: height,

        letterSpacing: letterSpacing,

      );

    }



    final textTheme = base.textTheme.copyWith(

      displaySmall: face(

        base.textTheme.displaySmall,

        fontSize: 40,

        weight: FontWeight.w700,

        height: 1.12,

        letterSpacing: -0.15,

      ),

      headlineMedium: face(

        base.textTheme.headlineMedium,

        fontSize: 30,

        weight: FontWeight.w700,

        height: 1.15,

      ),

      headlineSmall: face(

        base.textTheme.headlineSmall,

        fontSize: 26,

        weight: FontWeight.w700,

        height: 1.18,

      ),

      titleLarge: face(

        base.textTheme.titleLarge,

        fontSize: 24,

        weight: FontWeight.w700,

        height: 1.2,

      ),

      titleMedium: face(

        base.textTheme.titleMedium,

        fontSize: 18,

        weight: FontWeight.w700,

        height: 1.22,

      ),

      titleSmall: face(

        base.textTheme.titleSmall,

        fontSize: 16,

        weight: FontWeight.w600,

        height: 1.2,

      ),

      bodyLarge: face(

        base.textTheme.bodyLarge,

        fontSize: 18,

        weight: FontWeight.w500,

        height: 1.35,

        letterSpacing: 0.15,

      ),

      bodyMedium: face(

        base.textTheme.bodyMedium,

        fontSize: 16,

        weight: FontWeight.w500,

        height: 1.32,

        letterSpacing: 0.12,

      ),

      bodySmall: face(

        base.textTheme.bodySmall,

        fontSize: 14,

        weight: FontWeight.w500,

        height: 1.28,

      ),

      labelLarge: face(

        base.textTheme.labelLarge,

        fontSize: 16,

        weight: FontWeight.w700,

        height: 1.12,

        letterSpacing: 0.18,

      ),

      labelMedium: face(

        base.textTheme.labelMedium,

        fontSize: 14,

        weight: FontWeight.w700,

        height: 1.1,

        letterSpacing: 0.15,

      ),

      labelSmall: face(

        base.textTheme.labelSmall,

        fontSize: 12,

        weight: FontWeight.w600,

        height: 1.08,

      ),

    );



    return base.copyWith(

      textTheme: textTheme,

      extensions: [PlayTypography.fromTheme(textTheme, fontFamily)],

      appBarTheme: const AppBarTheme(

        elevation: 0,

        scrolledUnderElevation: 0,

        backgroundColor: Colors.transparent,

        foregroundColor: AppColors.ink,

        centerTitle: true,

      ),

      cardTheme: CardThemeData(

        color: AppColors.card,

        elevation: 0,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),

      ),

      filledButtonTheme: FilledButtonThemeData(

        style: FilledButton.styleFrom(

          minimumSize: const Size(64, 56),

          textStyle: face(

            base.textTheme.labelLarge,

            fontSize: 17,

            weight: FontWeight.w700,

            height: 1.1,

          ),

          shape: RoundedRectangleBorder(

            borderRadius: BorderRadius.circular(22),

          ),

        ),

      ),

      iconButtonTheme: IconButtonThemeData(

        style: IconButton.styleFrom(minimumSize: const Size(56, 56)),

      ),

    );

  }

}

