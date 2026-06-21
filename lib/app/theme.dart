import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Paleta premium para tienda de cigarros
  static const Color _primary = Color(0xFFC9A227);
  static const Color _primaryDark = Color(0xFF8B6914);
  static const Color _background = Color(0xFF1A1008);
  static const Color _surface = Color(0xFF2C1810);
  static const Color _surfaceVariant = Color(0xFF3D2518);
  static const Color _onSurface = Color(0xFFF5F0E8);
  static const Color _onSurfaceMuted = Color(0xFFA89880);
  static const Color _available = Color(0xFF4CAF82);
  static const Color _soldOut = Color(0xFFCF4040);
  static const Color _error = Color(0xFFCF6679);

  static ThemeData get dark {
    final base = ThemeData.dark();
    return base.copyWith(
      useMaterial3: true,
      colorScheme: const ColorScheme.dark(
        primary: _primary,
        secondary: _primaryDark,
        surface: _surface,
        surfaceContainerHighest: _surfaceVariant,
        onPrimary: Colors.black,
        onSurface: _onSurface,
        error: _error,
      ),
      scaffoldBackgroundColor: _background,
      cardTheme: CardTheme(
        color: _surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(
            color: Color(0x33C9A227),
            width: 0.8,
          ),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: _background,
        elevation: 0,
        titleTextStyle: GoogleFonts.playfairDisplay(
          color: _primary,
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: _primary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _primary,
          foregroundColor: Colors.black,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: _primary),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0x55C9A227), width: 0.8),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _error),
        ),
        labelStyle: const TextStyle(color: _onSurfaceMuted),
        hintStyle: const TextStyle(color: _onSurfaceMuted),
        prefixIconColor: _onSurfaceMuted,
      ),
      textTheme: GoogleFonts.latoTextTheme(base.textTheme).copyWith(
        displayLarge: GoogleFonts.playfairDisplay(
          color: _onSurface,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: GoogleFonts.playfairDisplay(
          color: _onSurface,
          fontSize: 26,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: GoogleFonts.playfairDisplay(
          color: _onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: const TextStyle(color: _onSurface, fontSize: 16),
        bodyLarge: const TextStyle(color: _onSurface, fontSize: 16),
        bodyMedium: const TextStyle(color: _onSurfaceMuted, fontSize: 14),
        labelLarge: const TextStyle(
          color: _onSurface,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      dividerColor: const Color(0x33C9A227),
    );
  }

  // Colores de disponibilidad accesibles desde cualquier parte
  static const Color availableColor = _available;
  static const Color soldOutColor = _soldOut;
  static const Color primaryColor = _primary;
  static const Color surfaceColor = _surface;
  static const Color mutedTextColor = _onSurfaceMuted;
}
