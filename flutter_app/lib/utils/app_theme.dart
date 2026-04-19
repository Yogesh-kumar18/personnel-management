// lib/utils/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  static const Color background    = Color(0xFF0D1117);
  static const Color surface       = Color(0xFF161B22);
  static const Color surfaceAlt    = Color(0xFF1C2430);
  static const Color accent        = Color(0xFF4FC3F7);
  static const Color accentGold    = Color(0xFFFFB347);
  static const Color accentGreen   = Color(0xFF56CF76);
  static const Color accentRed     = Color(0xFFEF5350);
  static const Color accentAmber   = Color(0xFFFFCA28);
  static const Color purple        = Color(0xFFB39DDB);
  static const Color textPrimary   = Color(0xFFE6EDF3);
  static const Color textSecondary = Color(0xFF8B949E);
  static const Color divider       = Color(0xFF21262D);
  static const Color cardBorder    = Color(0xFF30363D);

  // Font helpers using only system fonts — no network needed
  static TextStyle display(double size, FontWeight w, Color c, {double spacing = 0}) =>
      TextStyle(fontFamily: "monospace", fontSize: size, fontWeight: w, color: c, letterSpacing: spacing);

  static TextStyle body(double size, Color c, {FontWeight w = FontWeight.w400}) =>
      TextStyle(fontSize: size, fontWeight: w, color: c);

  static TextStyle mono(double size, Color c, {FontWeight w = FontWeight.w400, double spacing = 0}) =>
      TextStyle(fontFamily: "monospace", fontSize: size, fontWeight: w, color: c, letterSpacing: spacing);

  static ThemeData get dark {
    const base = TextStyle(color: textPrimary);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary:    accent,
        secondary:  accentGold,
        surface:    surface,
        error:      accentRed,
        onPrimary:  Colors.black,
        onSecondary:Colors.black,
        onSurface:  textPrimary,
      ),
      textTheme: TextTheme(
        displayLarge:  base.copyWith(fontFamily: "monospace", fontSize: 32, fontWeight: FontWeight.w700, letterSpacing: 2),
        displayMedium: base.copyWith(fontFamily: "monospace", fontSize: 24, fontWeight: FontWeight.w600),
        titleLarge:    base.copyWith(fontFamily: "monospace", fontSize: 20, fontWeight: FontWeight.w700),
        titleMedium:   base.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
        bodyLarge:     base.copyWith(fontSize: 15),
        bodyMedium:    base.copyWith(fontSize: 13, color: textSecondary),
        labelSmall:    base.copyWith(fontFamily: "monospace", fontSize: 11, color: textSecondary),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: surface,
        foregroundColor: textPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: "monospace",
          color: textPrimary, fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: 1.5,
        ),
        iconTheme: IconThemeData(color: accent),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          side: BorderSide(color: cardBorder, width: 1),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: accent,
        unselectedItemColor: textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceAlt,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: accent, width: 1.5),
        ),
        labelStyle: TextStyle(color: textSecondary),
        hintStyle: TextStyle(color: textSecondary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: TextStyle(fontFamily: "monospace", fontWeight: FontWeight.w700, fontSize: 15, letterSpacing: 1),
        ),
      ),
      dividerTheme: const DividerThemeData(color: divider, thickness: 1),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: surfaceAlt,
        contentTextStyle: TextStyle(color: textPrimary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
