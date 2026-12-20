import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_styles.dart';

/// PRIME Light and Dark themes.
abstract final class AppTheme {
  static ThemeData get lightTheme {
    const colorScheme = ColorScheme.light(
      primary: AppColors.cobalt,
      onPrimary: AppColors.white,
      primaryContainer: AppColors.ink,
      onPrimaryContainer: AppColors.white,
      surface: AppColors.canvas,
      surfaceContainer: AppColors.white,
      surfaceContainerLowest: AppColors.surface,
      surfaceContainerLow: AppColors.soft,
      surfaceContainerHigh: AppColors.border,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.muted,
      outlineVariant: AppColors.border,
      error: AppColors.error,
      errorContainer: AppColors.errorBg,
      onSecondary: AppColors.ink,
    );

    return _build(
      colorScheme: colorScheme,
      background: AppColors.canvas,
      cardColor: AppColors.surface,
      borderColor: AppColors.border,
      isDark: false,
    );
  }

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme.dark(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.cobalt,
      onPrimaryContainer: AppColors.white,
      surface: AppColors.darkCanvas,
      surfaceContainerLowest: AppColors.surfaceLowest,
      surfaceContainerLow: AppColors.darkSoft,
      surfaceContainer: AppColors.darkSurface,
      surfaceContainerHigh: AppColors.surfaceHigh,
      surfaceContainerHighest: AppColors.darkBorder,
      onSurface: AppColors.text,
      onSurfaceVariant: AppColors.darkMuted,
      outlineVariant: AppColors.darkBorder,
      error: AppColors.darkError,
      errorContainer: AppColors.darkErrorBg,
      onSecondary: AppColors.primary,
    );

    return _build(
      colorScheme: colorScheme,
      background: AppColors.darkCanvas,
      cardColor: AppColors.darkSurface,
      borderColor: AppColors.darkBorder,
      isDark: true,
    );
  }

  static ThemeData _build({
    required ColorScheme colorScheme,
    required Color background,
    required Color cardColor,
    required Color borderColor,
    required bool isDark,
  }) {
    return ThemeData(
      useMaterial3: true,
      brightness: isDark ? Brightness.dark : Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      textTheme: TextTheme(
        displayLarge: AppStyles.displayLarge,
        displaySmall: AppStyles.displayLargeMobile,
        displayMedium: AppStyles.headlineLarge,
        headlineLarge: AppStyles.headlineLargeMobile,
        headlineMedium: AppStyles.headlineMedium,
        headlineSmall: AppStyles.monoLarge.copyWith(color: colorScheme.primary),
        titleLarge: AppStyles.monoSmall.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        titleMedium: AppStyles.titleMedium,
        titleSmall: AppStyles.titleSmall.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        bodyMedium: AppStyles.bodyMedium,
        bodySmall: AppStyles.bodySmall.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        labelLarge: AppStyles.labelLarge,
        labelSmall: AppStyles.labelSmall.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        labelMedium: AppStyles.headlineSmall,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surfaceContainerLowest,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppStyles.headlineMedium.copyWith(
          color: colorScheme.onSurface,
        ),
      ),
      iconTheme: IconThemeData(size: 20, color: colorScheme.onSurfaceVariant),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainerLowest,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurfaceVariant,
        selectedLabelStyle: AppStyles.labelSmall,
        unselectedLabelStyle: AppStyles.labelSmall,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: borderColor),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: borderColor,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? AppColors.darkSoft : AppColors.surface,
        hintStyle: AppStyles.bodyMedium.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.error, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          overlayColor: AppColors.transparent,
          shadowColor: AppColors.transparent,
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          disabledBackgroundColor: colorScheme.surfaceContainerHighest,
          disabledForegroundColor: colorScheme.onSurfaceVariant,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: AppStyles.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          textStyle: AppStyles.labelLarge,
        ),
      ),
      // outlinedButtonTheme: OutlinedButtonThemeData(
      //   style: OutlinedButton.styleFrom(
      //     foregroundColor: colorScheme.onSurface,
      //     side: BorderSide(color: borderColor),
      //     shape: RoundedRectangleBorder(
      //       borderRadius: BorderRadius.circular(12),
      //     ),
      //     textStyle: AppStyles.labelLarge,
      //   ),
      // ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.surface,
        modalBackgroundColor: colorScheme.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
      ),
    );
  }
}
