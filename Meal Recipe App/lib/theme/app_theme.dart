import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const _primaryGreen = Color.fromARGB(255, 55, 121, 54);
  static const _beige = Color.fromARGB(255, 232, 229, 220);

  static ThemeData get theme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _primaryGreen,
      surface: _beige,
      primary: _primaryGreen,
      secondary: const Color.fromARGB(255, 231, 103, 6),
    );

    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
      scaffoldBackgroundColor: colorScheme.surface,

      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      cardTheme: CardThemeData(
        surfaceTintColor: colorScheme.secondary,
        elevation: 1.5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0xFFECE8DF)),
        ),
      ),

      textTheme: GoogleFonts.soraTextTheme(),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: _primaryGreen,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
