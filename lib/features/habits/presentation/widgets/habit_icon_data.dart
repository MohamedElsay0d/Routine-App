import 'package:flutter/material.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';

IconData habitIconData(HabitIcon icon) {
  switch (icon) {
    case HabitIcon.sun:
      return Icons.wb_sunny_outlined;
    case HabitIcon.journal:
      return Icons.article_outlined;
    case HabitIcon.water:
      return Icons.water_drop_outlined;
    case HabitIcon.moon:
      return Icons.dark_mode_outlined;
    case HabitIcon.leaf:
      return Icons.eco_outlined;
    case HabitIcon.heart:
      return Icons.favorite_border;
    case HabitIcon.coffee:
      return Icons.local_cafe_outlined;
    case HabitIcon.flame:
      return Icons.local_fire_department_outlined;
    case HabitIcon.music:
      return Icons.music_note_outlined;
    case HabitIcon.edit:
      return Icons.edit_outlined;
    case HabitIcon.bell:
      return Icons.notifications_outlined;
    case HabitIcon.clock:
      return Icons.schedule_outlined;
  }
}