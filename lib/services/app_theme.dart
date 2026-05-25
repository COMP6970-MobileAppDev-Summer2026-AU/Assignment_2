// =============================================================================
// services/app_theme.dart
// Centralized theme — sky gradient + color constants
// =============================================================================

import 'package:flutter/material.dart';

class AppTheme {
  // ── Brand Colors ────────────────────────────────────────────────────────────
  static const Color brown      = Color(0xFF6B3F1A);
  static const Color brownLight = Color(0xFFE07B39);
  static const Color cream      = Color(0xFFFFF0E6);

  // ── Sky Gradient ─────────────────────────────────────────────────────────────
  // Fixed gradient — never changes to dark background
  static const LinearGradient skyGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF87CEEB), // Sky blue top
      Color(0xFFB0E0FF), // Light blue mid
      Color(0xFFFFE4C4), // Warm peach bottom
    ],
    stops: [0.0, 0.5, 1.0],
  );

  static const LinearGradient appBarGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF6B3F1A),
      Color(0xFF8B5E3C),
    ],
  );

  // ── Theme Data ───────────────────────────────────────────────────────────────
  static ThemeData get theme => ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: brown,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.white,
        ),
        cardTheme: CardThemeData(
          elevation: 3,
          color: Colors.white.withValues(alpha: 0.92),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      );

  // ── Scaffold with sky gradient ────────────────────────────────────────────────
  static Widget gradientScaffold({
    required Widget child,
    PreferredSizeWidget? appBar,
    Widget? bottomNavigationBar,
    Widget? floatingActionButton,
  }) {
    return Container(
      decoration: const BoxDecoration(gradient: skyGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: appBar,
        body: child,
        bottomNavigationBar: bottomNavigationBar,
        floatingActionButton: floatingActionButton,
      ),
    );
  }
}
