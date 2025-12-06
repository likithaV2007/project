import 'package:flutter/material.dart';

class AppTheme {
  // Calm, autism-friendly color palette
  static const Color primaryCalm = Color(0xFF8FBC8F); // Sage green
  static const Color secondaryCalm = Color(0xFFE6E6FA); // Lavender
  static const Color backgroundCalm = Color(0xFFF8F8FF); // Ghost white
  static const Color surfaceCalm = Color(0xFFFFFFFF); // Pure white
  static const Color accentCalm = Color(0xFFDDA0DD); // Plum
  
  // Period tracking colors
  static const Color lightFlow = Color(0xFFFFB6C1); // Light pink
  static const Color mediumFlow = Color(0xFFFF69B4); // Hot pink
  static const Color heavyFlow = Color(0xFFDC143C); // Crimson
  
  static ThemeData get calmTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: primaryCalm,
        secondary: secondaryCalm,
        surface: backgroundCalm,
        onPrimary: Colors.white,
        onSecondary: Colors.black87,
        onSurface: Colors.black87,
      ),
      
      // Large, accessible text
      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
        headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(fontSize: 18, height: 1.5),
        bodyMedium: TextStyle(fontSize: 16, height: 1.4),
        labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      
      // Accessible button styles
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(120, 56), // Large touch targets
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      
      // Card styling
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.all(8),
      ),
      
      // App bar styling
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryCalm,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
    );
  }
}