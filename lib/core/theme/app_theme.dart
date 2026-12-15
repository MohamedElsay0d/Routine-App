import 'package:flutter/material.dart';
import 'package:routine_app/core/theme/app_colors.dart';
import 'package:routine_app/core/theme/app_palette.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/core/theme/app_typography.dart';

/// Builds the two [ThemeData]s from the Figma design tokens.
///
/// Rules:
/// * `ColorScheme.fromSeed(...).copyWith(...)` keeps the ~20 derived roles
///   (tertiary, surfaceContainer*, inverse*) consistent with our palette.
/// * Tokens that Material does not have live in [AppPalette].
/// * Every color comes from the scheme/palette, so dark mode never leaks.
abstract final class AppTheme {
  static final ThemeData light = _build(
    scheme:
        ColorScheme.fromSeed(
          seedColor: AppColors.primaryLight,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.primaryLight,
          onPrimary: AppColors.onPrimaryLight,
          primaryContainer: AppColors.primaryLightContainer,
          onPrimaryContainer: AppColors.onPrimaryLightContainer,
          secondary: AppColors.secondaryLight,
          onSecondary: AppColors.onSecondaryLight,
          // The design uses the mint container as the "selected" tint,
          // so nav indicators and selected chips stay green, not orange.
          secondaryContainer: AppColors.primaryLightContainer,
          onSecondaryContainer: AppColors.onPrimaryLightContainer,
          error: AppColors.lightError,
          onError: AppColors.lightOnError,
          surface: AppColors.surfaceLight,
          onSurface: AppColors.lightOnSurface,
          // design token surfaceVariant -> M3 surfaceContainerHighest
          surfaceContainerHighest: AppColors.surfaceVariantLight,
          onSurfaceVariant: AppColors.lightOnSurfaceVariant,
          // design interactiveOutline -> M3 outline (inputs, important borders)
          outline: AppColors.lightInteractiveOutline,
          // design outline -> M3 outlineVariant (hairlines, dividers)
          outlineVariant: AppColors.lightOutline,
          scrim: AppColors.lightScrim,
        ),
    scaffoldBackground: AppColors.backgroundLight,
    palette: AppPalette.light,
  );

  static final ThemeData dark = _build(
    scheme:
        ColorScheme.fromSeed(
          seedColor: AppColors.primaryDark,
          brightness: Brightness.dark,
        ).copyWith(
          primary: AppColors.primaryDark,
          onPrimary: AppColors.onPrimaryDark,
          primaryContainer: AppColors.primaryDarkContainer,
          onPrimaryContainer: AppColors.onPrimaryDarkContainer,
          secondary: AppColors.secondaryDark,
          onSecondary: AppColors.onSecondaryDark,
          secondaryContainer: AppColors.primaryDarkContainer,
          onSecondaryContainer: AppColors.onPrimaryDarkContainer,
          error: AppColors.darkError,
          onError: AppColors.darkOnError,
          surface: AppColors.surfaceDark,
          onSurface: AppColors.darkOnSurface,
          surfaceContainerHighest: AppColors.surfaceVariantDark,
          onSurfaceVariant: AppColors.darkOnSurfaceVariant,
          outline: AppColors.darkInteractiveOutline,
          outlineVariant: AppColors.darkOutline,
          scrim: AppColors.darkScrim,
        ),
    scaffoldBackground: AppColors.backgroundDark,
    palette: AppPalette.dark,
  );

  static ThemeData _build({
    required ColorScheme scheme,
    required Color scaffoldBackground,
    required AppPalette palette,
  }) {
    final TextTheme text = AppTypography.textTheme;

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffoldBackground,
      textTheme: text,
      extensions: <ThemeExtension<dynamic>>[palette],

      // ===== AppBar =====
      appBarTheme: AppBarThemeData(
        backgroundColor: scaffoldBackground,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge?.copyWith(color: scheme.onSurface),
      ),

      // ===== Card =====
      cardTheme: CardThemeData(
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardBorder,
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),

      // ===== Buttons =====
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 56),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.space24,
            vertical: AppSpacing.space16,
          ),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBorder),
          textStyle: text.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 56),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.space24,
            vertical: AppSpacing.space16,
          ),
          foregroundColor: scheme.primary,
          side: BorderSide(color: scheme.outline),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBorder),
          textStyle: text.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.space16,
            vertical: AppSpacing.space12,
          ),
          foregroundColor: scheme.primary,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBorder),
          textStyle: text.labelLarge,
        ),
      ),

      // ===== Inputs =====
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: scheme.surfaceContainerHighest,
        contentPadding: const EdgeInsets.all(AppSpacing.space16),
        hintStyle: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        labelStyle: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        floatingLabelStyle: text.labelLarge?.copyWith(color: scheme.primary),
        errorStyle: text.bodyMedium?.copyWith(color: scheme.error),
        border: OutlineInputBorder(
          borderRadius: AppRadius.inputBorder,
          borderSide: BorderSide(color: scheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.inputBorder,
          borderSide: BorderSide(color: scheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.inputBorder,
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.inputBorder,
          borderSide: BorderSide(color: scheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppRadius.inputBorder,
          borderSide: BorderSide(color: scheme.error, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.inputBorder,
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
      ),

      // ===== Chips (schedule days, filters) =====
      chipTheme: ChipThemeData(
        backgroundColor: scheme.surface,
        selectedColor: scheme.primaryContainer,
        disabledColor: scheme.surfaceContainerHighest,
        side: BorderSide(color: scheme.outlineVariant),
        shape: const StadiumBorder(),
        showCheckmark: false,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space12,
          vertical: AppSpacing.space8,
        ),
        labelStyle: text.labelLarge?.copyWith(color: scheme.onSurfaceVariant),
        secondaryLabelStyle: text.labelLarge?.copyWith(
          color: scheme.onPrimaryContainer,
        ),
      ),

      // ===== Bottom navigation =====
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: scheme.primaryContainer,
        elevation: 0,
        height: 72,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return text.labelMedium?.copyWith(
            color: selected ? scheme.primary : scheme.onSurfaceVariant,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 24,
            color: selected
                ? scheme.onPrimaryContainer
                : scheme.onSurfaceVariant,
          );
        }),
      ),

      // ===== Snackbar =====
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: text.bodyMedium?.copyWith(
          color: scheme.onInverseSurface,
        ),
        actionTextColor: scheme.inversePrimary,
        elevation: 2,
        insetPadding: const EdgeInsets.all(AppSpacing.space16),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBorder),
      ),

      // ===== Bottom sheet =====
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: scheme.surface,
        modalBarrierColor: scheme.scrim.withValues(alpha: 0.5),
        showDragHandle: true,
        dragHandleColor: scheme.outlineVariant,
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.sheetBorder,
        ),
      ),

      // ===== FAB ("Add habit") =====
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        elevation: 2,
        highlightElevation: 4,
        extendedPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space20,
        ),
        extendedTextStyle: text.labelLarge,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBorder),
      ),

      // ===== Progress (streak ring, stats) =====
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        circularTrackColor: palette.track,
        linearTrackColor: palette.track,
      ),

      // ===== Dividers =====
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
