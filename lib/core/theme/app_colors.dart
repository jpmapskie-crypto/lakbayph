import 'package:flutter/material.dart';

/// Brand color tokens for LakbayPH.
/// Mirrors `docs/BRANDING.md` § 3.
class AppColors {
  AppColors._();

  // Brand
  static const emerald600 = Color(0xFF0E8F6E);
  static const emerald500 = Color(0xFF14A37D);
  static const emerald100 = Color(0xFFD7F2E8);
  static const sky500 = Color(0xFF3FA8FF);
  static const sky300 = Color(0xFF8DCBFF);

  static const brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [emerald600, sky500],
  );

  // Light neutrals
  static const lightCanvas = Color(0xFFFAFAFA);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightText = Color(0xFF0F1417);
  static const lightTextSecondary = Color(0xFF5C6770);
  static const lightTextTertiary = Color(0xFF9AA3AB);
  static const lightBorder = Color(0xFFECEEF1);

  // Dark neutrals
  static const darkCanvas = Color(0xFF0B0F12);
  static const darkSurface = Color(0xFF141A1F);
  static const darkText = Color(0xFFF4F6F8);
  static const darkTextSecondary = Color(0xFFA6B0B8);
  static const darkBorder = Color(0xFF1F262C);

  // Semantic
  static const success = Color(0xFF10B981);
  static const warning = Color(0xFFF59E0B);
  static const danger = Color(0xFFEF4444);
  static const info = Color(0xFF3FA8FF);

  /// Color used for comfort score gradient bands.
  static Color comfortColor(double score) {
    if (score >= 9) return emerald600;
    if (score >= 7) return emerald500;
    if (score >= 5) return warning;
    return danger;
  }
}
