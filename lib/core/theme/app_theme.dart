import 'package:flutter/material.dart';
import 'package:routine_app/core/theme/app_colors.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';

class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: AppColors.primaryLight,
          brightness: Brightness.light,
        ).copyWith(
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
    // ===== Card =====
    cardTheme: CardThemeData(
      color: AppColors.surfaceLight,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.cardBorder,
        side: BorderSide(color: AppColors.lightOutline),
      ),
    ),
    // ===== Button =====
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: Size.fromHeight(56),
        padding: EdgeInsets.all(AppSpacing.space16),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBorder),
        textStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    ),
    // ===== Input =====
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.all(AppSpacing.space16),
      hintStyle: TextStyle(color: AppColors.lightOnSurfaceVariant),
      border: OutlineInputBorder(
        borderRadius: AppRadius.inputBorder,
        borderSide: BorderSide(color: AppColors.lightOutline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.inputBorder,
        borderSide: BorderSide(color: AppColors.primaryLight, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: AppRadius.inputBorder,
        borderSide: BorderSide(color: AppColors.lightError),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: AppRadius.inputBorder,
        borderSide: BorderSide(color: AppColors.lightError, width: 2),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: AppRadius.inputBorder,
        borderSide: BorderSide(color: AppColors.lightOnSurfaceVariant),
      ),
    ),
    // ===== Chip =====
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.lightOnSurfaceVariant,
      selectedColor: AppColors.primaryLightContainer,
      disabledColor: AppColors.lightOnSurfaceVariant,
      side: BorderSide(color: AppColors.lightOutline),
      showCheckmark: false,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space12,
        vertical: AppSpacing.space8,
      ),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.inputBorder),
      labelStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.lightOnSurfaceVariant,
      ),
      secondaryLabelStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.onPrimaryLightContainer,
      ),
    ),

    // ===== Snackbar =====
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.lightOnSurface,
      contentTextStyle: TextStyle(fontSize: 14, color: AppColors.surfaceLight),
      actionTextColor: AppColors.primaryLightContainer,
      elevation: 2,
      insetPadding: const EdgeInsets.all(AppSpacing.space16),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBorder),
    ),

    // ===== Bottom sheet =====
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.lightOnSurface,
      surfaceTintColor: Colors.transparent,
      modalBackgroundColor: AppColors.lightOnSurface,
      modalBarrierColor: AppColors.lightScrim.withValues(alpha: 0.6),
      showDragHandle: true,
      dragHandleColor: AppColors.lightOutline,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetBorder),
    ),

    // ===== FAB ("Add habit") =====
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryLight,
      foregroundColor: AppColors.onPrimaryLight,
      elevation: 2,
      highlightElevation: 4,
      extendedPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space20,
      ),
      extendedTextStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBorder),
    ),
  );

  static final dark = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: AppColors.primaryDark,
          brightness: Brightness.dark,
        ).copyWith(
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
    // ===== Card =====
    cardTheme: CardThemeData(
      color: AppColors.surfaceDark,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.cardBorder,
        side: BorderSide(color: AppColors.darkOutline),
      ),
    ),
    // ===== Button =====
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: Size.fromHeight(56),
        padding: EdgeInsets.all(AppSpacing.space16),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBorder),
        textStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    ),
    // ===== Input =====
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.all(AppSpacing.space16),
      hintStyle: TextStyle(color: AppColors.darkOnSurfaceVariant),
      border: OutlineInputBorder(
        borderRadius: AppRadius.inputBorder,
        borderSide: BorderSide(color: AppColors.darkOutline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.inputBorder,
        borderSide: BorderSide(color: AppColors.primaryDark, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: AppRadius.inputBorder,
        borderSide: BorderSide(color: AppColors.darkError),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: AppRadius.inputBorder,
        borderSide: BorderSide(color: AppColors.darkError, width: 2),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: AppRadius.inputBorder,
        borderSide: BorderSide(color: AppColors.darkOnSurfaceVariant),
      ),
    ),
    // ===== Chip =====
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.darkOnSurfaceVariant,
      selectedColor: AppColors.primaryDarkContainer,
      disabledColor: AppColors.darkOnSurfaceVariant,
      side: BorderSide(color: AppColors.lightOutline),
      showCheckmark: false,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space12,
        vertical: AppSpacing.space8,
      ),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.inputBorder),
      labelStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.darkOnSurfaceVariant,
      ),
      secondaryLabelStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.onPrimaryDarkContainer,
      ),
    ),

    // ===== Snackbar =====
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.darkOnSurface,
      contentTextStyle: TextStyle(fontSize: 14, color: AppColors.surfaceDark),
      actionTextColor: AppColors.primaryDarkContainer,
      elevation: 2,
      insetPadding: const EdgeInsets.all(AppSpacing.space16),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBorder),
    ),

    // ===== Bottom sheet =====
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.darkOnSurface,
      surfaceTintColor: Colors.transparent,
      modalBackgroundColor: AppColors.darkOnSurface,
      modalBarrierColor: AppColors.darkScrim.withValues(alpha: 0.6),
      showDragHandle: true,
      dragHandleColor: AppColors.darkOutline,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetBorder),
    ),

    // ===== FAB ("Add habit") =====
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryDark,
      foregroundColor: AppColors.onPrimaryDark,
      elevation: 2,
      highlightElevation: 4,
      extendedPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space20,
      ),
      extendedTextStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBorder),
    ),
  );
}
