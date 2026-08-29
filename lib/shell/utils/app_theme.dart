import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_util.dart';

abstract final class AppTheme {
  static ColorScheme get darkColorScheme => const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.darkBackground,
        surfaceContainer: AppColors.darkSurface,
        error: AppColors.expenseText,
        errorContainer: AppColors.expenseContainer,
        primaryContainer: AppColors.incomeContainer,
        tertiary: AppColors.incomeText,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: Colors.white,
        onSurfaceVariant: AppColors.darkOnSurfaceVariant,
        outline: AppColors.darkOutline,
      );

  static ColorScheme get lightColorScheme => const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.lightBackground,
        surfaceContainer: AppColors.lightSurface,
        error: AppColors.expenseText,
        errorContainer: AppColors.expenseContainer,
        primaryContainer: AppColors.incomeContainer,
        tertiary: AppColors.incomeText,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.darkBackground,
        onSurfaceVariant: AppColors.lightOnSurfaceVariant,
        outline: AppColors.lightOutline,
      );

  static ThemeData get darkTheme => _buildTheme(darkColorScheme);

  static ThemeData get lightTheme => _buildTheme(lightColorScheme);

  static ThemeData _buildTheme(ColorScheme colorScheme) {
    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      canvasColor: colorScheme.surface,
      
      // AppBar Theme configuration
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: colorScheme.onSurface),
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: AppUtil.sp(18),
          fontWeight: FontWeight.w600,
        ),
      ),
      
      // Card Theme configuration
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainer,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      
      // Button Theme configuration
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
          minimumSize: const Size.fromHeight(56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: TextStyle(
            fontSize: AppUtil.sp(16),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      
      // Outlined Button Theme configuration
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: colorScheme.surfaceContainer,
          foregroundColor: colorScheme.onSurface,
          side: BorderSide(color: colorScheme.outline),
          elevation: 0,
          minimumSize: const Size.fromHeight(56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: TextStyle(
            fontSize: AppUtil.sp(16),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      // Text Field / Input Decoration Theme configuration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainer,
        hintStyle: TextStyle(
          color: colorScheme.onSurfaceVariant.withAlpha(153),
          fontSize: AppUtil.sp(16),
        ),
        labelStyle: TextStyle(
          color: colorScheme.onSurfaceVariant,
          fontSize: AppUtil.sp(14),
          fontWeight: FontWeight.w500,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: colorScheme.primary,
            width: 1.5,
          ),
        ),
      ),
      
      // Text Theme configuration
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          color: colorScheme.onSurface,
          fontSize: AppUtil.sp(32),
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          color: colorScheme.onSurface,
          fontSize: AppUtil.sp(24),
          fontWeight: FontWeight.bold,
        ),
        titleLarge: TextStyle(
          color: colorScheme.onSurface,
          fontSize: AppUtil.sp(20),
          fontWeight: FontWeight.w600,
        ),
        titleMedium: TextStyle(
          color: colorScheme.onSurface,
          fontSize: AppUtil.sp(16),
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(
          color: colorScheme.onSurface,
          fontSize: AppUtil.sp(16),
          fontWeight: FontWeight.normal,
        ),
        bodyMedium: TextStyle(
          color: colorScheme.onSurfaceVariant,
          fontSize: AppUtil.sp(14),
          fontWeight: FontWeight.normal,
        ),
        labelLarge: TextStyle(
          color: colorScheme.onSurfaceVariant,
          fontSize: AppUtil.sp(12),
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
        labelMedium: TextStyle(
          color: colorScheme.onSurfaceVariant,
          fontSize: AppUtil.sp(12),
          fontWeight: FontWeight.w500,
        ),
        bodySmall: TextStyle(
          color: colorScheme.onSurfaceVariant,
          fontSize: AppUtil.sp(13),
          fontWeight: FontWeight.normal,
        ),
      ),
    );
  }
}

