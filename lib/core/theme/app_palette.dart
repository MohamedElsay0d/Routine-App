import 'package:flutter/material.dart';
import 'package:routine_app/core/theme/app_colors.dart';

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.streak,
    required this.success,
    required this.track,
    required this.interactiveOutline,
    required this.habitAccents,
  });

  static const AppPalette light = AppPalette(
    streak: AppColors.lightStreak,
    success: AppColors.lightSuccess,
    track: AppColors.lightTrack,
    interactiveOutline: AppColors.lightInteractiveOutline,
    habitAccents: <Color>[
      AppColors.lightAccentMint,
      AppColors.lightAccentPeach,
      AppColors.lightAccentBlue,
      AppColors.lightAccentLilac,
      AppColors.lightAccentGold,
      AppColors.lightAccentRose,
    ],
  );

  static const AppPalette dark = AppPalette(
    streak: AppColors.darkStreak,
    success: AppColors.darkSuccess,
    track: AppColors.darkTrack,
    interactiveOutline: AppColors.darkInteractiveOutline,
    habitAccents: <Color>[
      AppColors.darkAccentMint,
      AppColors.darkAccentPeach,
      AppColors.darkAccentBlue,
      AppColors.darkAccentLilac,
      AppColors.darkAccentGold,
      AppColors.darkAccentRose,
    ],
  );

  final Color streak;
  final Color success;
  final Color track;
  final Color interactiveOutline;
  final List<Color> habitAccents;

  @override
  AppPalette copyWith({
    Color? streak,
    Color? success,
    Color? track,
    Color? interactiveOutline,
    List<Color>? habitAccents,
  }) {
    return AppPalette(
      streak: streak ?? this.streak,
      success: success ?? this.success,
      track: track ?? this.track,
      interactiveOutline: interactiveOutline ?? this.interactiveOutline,
      habitAccents: habitAccents ?? this.habitAccents,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) {
      return this;
    }
    return AppPalette(
      streak: Color.lerp(streak, other.streak, t)!,
      success: Color.lerp(success, other.success, t)!,
      track: Color.lerp(track, other.track, t)!,
      interactiveOutline: Color.lerp(
        interactiveOutline,
        other.interactiveOutline,
        t,
      )!,
      habitAccents: <Color>[
        for (var i = 0; i < habitAccents.length; i++)
          Color.lerp(habitAccents[i], other.habitAccents[i], t)!,
      ],
    );
  }
}
