import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFAECB1F);
  static const Color secondary = Color(0xFFAECB1F);
  static const Color accent = Color(0xFFAECB1F);
  
  static const Color background = Color(0xFF000000);
  static const Color surface = Color(0xFF1A1A1A);
  static const Color surfaceLight = Color(0xFF2A2A2A);
  static const Color surfaceDark = Color(0xFF000000);
  
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color textHint = Color(0xFF8A8A8A);
  static const Color textOnGradient = Color(0xFFFFFFFF);
  
  static const Color success = Color(0xFFAECB1F);
  static const Color warning = Color(0xFFAECB1F);
  static const Color error = Color(0xFFAECB1F);
  static const Color info = Color(0xFFAECB1F);
  
  static const Color cardBackground = Color(0xFF000000);
  static const Color inputBackground = Color(0xFF1A1A1A);
  static const Color borderColor = Color(0xFFAECB1F);
  
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFAECB1F), Color(0xFFAECB1F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF000000), Color(0xFF000000)],
  );
  
  static const LinearGradient surfaceGradient = LinearGradient(
    colors: [Color(0xFF000000), Color(0xFF000000)],
  );
}