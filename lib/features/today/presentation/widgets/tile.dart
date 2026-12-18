import 'package:flutter/material.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';

class Tile extends StatelessWidget {
  const Tile({
    super.key,
    required this.habit,
    required this.accent,
    required this.done,
    required this.onTap,
  });

  final HabitModel habit;
  final Color accent;
  final bool done;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    return Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.button),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {}, // TODO : will change to details of Habit
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.space12,
            vertical: AppSpacing.space8,
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(AppRadius.input),
                ),
                child: Icon(
                  _habitIcon(habit.icon),
                  size: 20,
                  color: scheme.onSurface,
                ),
              ),
              const SizedBox(width: AppSpacing.space12),
              Expanded(
                child: Text(
                  habit.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.titleMedium,
                ),
              ),
              const SizedBox(width: AppSpacing.space8),
              InkWell(
                onTap: onTap,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: done ? scheme.primary : null,
                    shape: BoxShape.circle,
                    border: done
                        ? null
                        : Border.all(color: scheme.outline, width: 1.5),
                  ),
                  child: done
                      ? Icon(Icons.check, size: 16, color: scheme.onPrimary)
                      : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

IconData _habitIcon(HabitIcon icon) {
  switch (icon) {
    case HabitIcon.water:
      return Icons.water_drop_outlined;
    case HabitIcon.meditation:
      return Icons.self_improvement;
    case HabitIcon.walk:
      return Icons.wb_sunny_outlined;
    case HabitIcon.reading:
      return Icons.menu_book_outlined;
    case HabitIcon.sleep:
      return Icons.bedtime_outlined;
    case HabitIcon.journal:
      return Icons.edit_note_outlined;
    case HabitIcon.workout:
      return Icons.fitness_center_outlined;
    case HabitIcon.healthyEating:
      return Icons.eco_outlined;
  }
}
