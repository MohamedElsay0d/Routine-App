import 'package:flutter/material.dart';
import 'package:routine_app/core/theme/app_colors.dart';

class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primaryLight,
      onPrimary: AppColors.onPrimaryLight,
      secondary: AppColors.secondaryLight,
      onSecondary: AppColors.onSecondaryLight,
      error: AppColors.lightError,
      onError: AppColors.lightOnError,
      surface: AppColors.surfaceLight,
      onSurface: AppColors.lightOnSurface,
      primaryContainer: AppColors.primaryLightContainer,
      onPrimaryContainer: AppColors.onPrimaryLightContainer,
      onSurfaceVariant: AppColors.lightOnSurfaceVariant,
      outline: AppColors.lightInteractiveOutline,
      outlineVariant: AppColors.lightOutline,
      scrim: AppColors.lightScrim,
    ),
  );

  static final dark = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.primaryDark,
      onPrimary: AppColors.onPrimaryDark,
      secondary: AppColors.secondaryDark,
      onSecondary: AppColors.onSecondaryDark,
      error: AppColors.darkError,
      onError: AppColors.darkOnError,
      surface: AppColors.surfaceDark,
      onSurface: AppColors.darkOnSurface,
      primaryContainer: AppColors.primaryDarkContainer,
      onPrimaryContainer: AppColors.onPrimaryDarkContainer,
      onSurfaceVariant: AppColors.darkOnSurfaceVariant,
      outline: AppColors.darkInteractiveOutline,
      outlineVariant: AppColors.darkOutline,
      scrim: AppColors.darkScrim,
    ),
  );
}
