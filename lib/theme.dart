import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors
  static const Color lightBg = Color(0xFFFAFAFA);
  static const Color darkBg = Color(0xFF0A0A0A);
  
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color darkSurface = Color(0xFF141414);

  static const Color lightText = Color(0xFF0F172A);
  static const Color lightTextMuted = Color(0xFF64748B);
  
  static const Color darkText = Color(0xFFF8FAFC);
  static const Color darkTextMuted = Color(0xFF94A3B8);

  static const Color accentColor = Color(0xFF10B981); // Emerald Green
  
  // Animation Curves (Emil's principles)
  static const Curve easeOutCurve = Cubic(0.23, 1.0, 0.32, 1.0);
  static const Curve easeInOutCurve = Cubic(0.77, 0.0, 0.175, 1.0);

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: lightBg,
      primaryColor: accentColor,
      colorScheme: const ColorScheme.light(
        primary: accentColor,
        surface: lightSurface,
        onSurface: lightText,
      ),
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(color: lightText, fontWeight: FontWeight.w700, letterSpacing: -1.5),
        displayMedium: GoogleFonts.inter(color: lightText, fontWeight: FontWeight.w600, letterSpacing: -1.0),
        bodyLarge: GoogleFonts.inter(color: lightText, fontSize: 16),
        bodyMedium: GoogleFonts.inter(color: lightTextMuted, fontSize: 14),
      ),
      cardTheme: CardThemeData(
        color: lightSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.grey.withOpacity(0.2), width: 1),
        ),
      ),
      useMaterial3: true,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBg,
      primaryColor: accentColor,
      colorScheme: const ColorScheme.dark(
        primary: accentColor,
        surface: darkSurface,
        onSurface: darkText,
      ),
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(color: darkText, fontWeight: FontWeight.w700, letterSpacing: -1.5),
        displayMedium: GoogleFonts.inter(color: darkText, fontWeight: FontWeight.w600, letterSpacing: -1.0),
        bodyLarge: GoogleFonts.inter(color: darkText, fontSize: 16),
        bodyMedium: GoogleFonts.inter(color: darkTextMuted, fontSize: 14),
      ),
      cardTheme: CardThemeData(
        color: darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.white.withOpacity(0.1), width: 1),
        ),
      ),
      useMaterial3: true,
    );
  }
}
