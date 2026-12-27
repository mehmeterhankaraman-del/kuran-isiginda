import 'package:flutter/material.dart';

enum AppThemeMode { light, sepia, dark }

class AppTheme {
  static const emerald = Color(0xFF0F5C3E);
  static const gold = Color(0xFFC2963E);

  static ThemeData light() => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFFAF8F3),
        colorScheme: ColorScheme.fromSeed(
          seedColor: emerald,
          primary: emerald,
          secondary: gold,
          surface: Colors.white,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFE5E0D5)),
          ),
        ),
      );

  static ThemeData sepia() => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF3EAD6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: emerald,
          primary: emerald,
          secondary: const Color(0xFFB0822B),
          surface: const Color(0xFFFBF5E6),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFFFBF5E6),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFDFD1B4)),
          ),
        ),
      );

  static ThemeData dark() => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0C141D),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF22A06B),
          brightness: Brightness.dark,
          primary: const Color(0xFF22A06B),
          secondary: const Color(0xFFDFB45B),
          surface: const Color(0xFF14202E),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF14202E),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFF24364B)),
          ),
        ),
      );
}
