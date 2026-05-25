import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  AppTypography._();

  static TextTheme textTheme(Brightness b) {
    final base = b == Brightness.light ? Colors.black : Colors.white;
    final inter = GoogleFonts.interTextTheme();
    final display = GoogleFonts.plusJakartaSans;

    return TextTheme(
      // display
      displayLarge: display(
        fontSize: 34,
        height: 40 / 34,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: base,
      ),
      displayMedium: display(
        fontSize: 28,
        height: 34 / 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: base,
      ),
      // titles
      titleLarge: inter.titleLarge?.copyWith(
        fontSize: 22,
        height: 28 / 22,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: base,
      ),
      titleMedium: inter.titleMedium?.copyWith(
        fontSize: 17,
        height: 22 / 17,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
        color: base,
      ),
      // body
      bodyLarge: inter.bodyLarge?.copyWith(
        fontSize: 17,
        height: 24 / 17,
        fontWeight: FontWeight.w400,
        color: base,
      ),
      bodyMedium: inter.bodyMedium?.copyWith(
        fontSize: 15,
        height: 22 / 15,
        fontWeight: FontWeight.w400,
        color: base,
      ),
      // caption / overline
      labelLarge: inter.labelLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: base,
      ),
      labelMedium: inter.labelMedium?.copyWith(
        fontSize: 13,
        height: 18 / 13,
        fontWeight: FontWeight.w500,
        color: base,
      ),
      labelSmall: inter.labelSmall?.copyWith(
        fontSize: 11,
        height: 14 / 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
        color: base,
      ),
    );
  }
}
