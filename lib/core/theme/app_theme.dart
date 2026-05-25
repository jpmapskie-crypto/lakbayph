import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness b) {
    final isLight = b == Brightness.light;
    final canvas = isLight ? AppColors.lightCanvas : AppColors.darkCanvas;
    final surface = isLight ? AppColors.lightSurface : AppColors.darkSurface;
    final textPrimary = isLight ? AppColors.lightText : AppColors.darkText;
    final textSecondary =
        isLight ? AppColors.lightTextSecondary : AppColors.darkTextSecondary;
    final border = isLight ? AppColors.lightBorder : AppColors.darkBorder;

    final scheme = ColorScheme(
      brightness: b,
      primary: AppColors.emerald600,
      onPrimary: Colors.white,
      secondary: AppColors.sky500,
      onSecondary: Colors.white,
      error: AppColors.danger,
      onError: Colors.white,
      surface: surface,
      onSurface: textPrimary,
      surfaceContainerHighest: isLight
          ? const Color(0xFFF1F3F5)
          : const Color(0xFF1A2127),
      outline: border,
      outlineVariant: border,
    );

    final textTheme = AppTypography.textTheme(b);

    return ThemeData(
      useMaterial3: true,
      brightness: b,
      colorScheme: scheme,
      scaffoldBackgroundColor: canvas,
      textTheme: textTheme,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      appBarTheme: AppBarTheme(
        backgroundColor: canvas,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleMedium,
        systemOverlayStyle: isLight
            ? SystemUiOverlayStyle.dark
            : SystemUiOverlayStyle.light,
      ),
      iconTheme: IconThemeData(color: textPrimary, size: 22),
      dividerTheme: DividerThemeData(color: border, thickness: 1, space: 1),
      cardTheme: CardThemeData(
        color: surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          side: BorderSide(color: border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        hintStyle: textTheme.bodyMedium?.copyWith(color: textSecondary),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppColors.emerald600, width: 1.5),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusXl),
          ),
        ),
        showDragHandle: true,
        dragHandleColor: border,
      ),
      extensions: [
        LakbayColors(
          canvas: canvas,
          text: textPrimary,
          textSecondary: textSecondary,
          textTertiary: isLight
              ? AppColors.lightTextTertiary
              : AppColors.darkTextSecondary,
          border: border,
          frost: isLight
              ? Colors.white.withValues(alpha: 0.72)
              : AppColors.darkSurface.withValues(alpha: 0.64),
        ),
      ],
    );
  }
}

/// Custom ThemeExtension for tokens not natively in ThemeData.
@immutable
class LakbayColors extends ThemeExtension<LakbayColors> {
  final Color canvas;
  final Color text;
  final Color textSecondary;
  final Color textTertiary;
  final Color border;
  final Color frost;

  const LakbayColors({
    required this.canvas,
    required this.text,
    required this.textSecondary,
    required this.textTertiary,
    required this.border,
    required this.frost,
  });

  @override
  LakbayColors copyWith({
    Color? canvas,
    Color? text,
    Color? textSecondary,
    Color? textTertiary,
    Color? border,
    Color? frost,
  }) =>
      LakbayColors(
        canvas: canvas ?? this.canvas,
        text: text ?? this.text,
        textSecondary: textSecondary ?? this.textSecondary,
        textTertiary: textTertiary ?? this.textTertiary,
        border: border ?? this.border,
        frost: frost ?? this.frost,
      );

  @override
  LakbayColors lerp(ThemeExtension<LakbayColors>? other, double t) {
    if (other is! LakbayColors) return this;
    return LakbayColors(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      text: Color.lerp(text, other.text, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      border: Color.lerp(border, other.border, t)!,
      frost: Color.lerp(frost, other.frost, t)!,
    );
  }
}

extension LakbayThemeX on BuildContext {
  LakbayColors get lk => Theme.of(this).extension<LakbayColors>()!;
}
