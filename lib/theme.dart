import 'package:flutter/material.dart';

class CafeQuestTheme {
  // Brand Color Palette (from image)
  static const Color darkPlum = Color(0xFF4C1D3D);
  static const Color berry = Color(0xFF852E4E);
  static const Color rose = Color(0xFFA33757);
  static const Color salmon = Color(0xFFDC586D);
  static const Color peach = Color(0xFFFB9590);
  static const Color cream = Color(0xFFFFBB94);

  // Background and neutrals
  static const Color background = Color(0xFFFAF2EE);
  static const Color surface = Colors.white;
  static const Color onBackground = Color(0xFF2D1625);
  static const Color onSurface = Color(0xFF2D1625);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: darkPlum,
        onPrimary: Colors.white,
        secondary: berry,
        onSecondary: Colors.white,
        error: Colors.redAccent,
        onError: Colors.white,
        background: background,
        onBackground: onBackground,
        surface: surface,
        onSurface: onSurface,
      ),
      scaffoldBackgroundColor: background,
      cardTheme: CardThemeData(
        color: surface,
        elevation: 2,
        shadowColor: darkPlum.withOpacity(0.08),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: darkPlum,
          letterSpacing: -0.5,
        ),
        headlineMedium: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: darkPlum,
          letterSpacing: -0.5,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: darkPlum,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: onBackground,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          color: onBackground,
          height: 1.4,
        ),
        bodyMedium: TextStyle(
          fontSize: 13,
          color: rose,
          height: 1.4,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: darkPlum),
      ),
    );
  }

  static BoxDecoration gradientBackground() {
    return const BoxDecoration(
      gradient: LinearGradient(
        colors: [background, Color(0xFFF3E5DE)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
    );
  }

  static BoxDecoration premiumCardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(
          color: darkPlum.withOpacity(0.05),
          blurRadius: 16,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}
