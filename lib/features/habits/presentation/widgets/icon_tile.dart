import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';
import 'package:routine_app/features/habits/presentation/widgets/habit_icon_data.dart';

class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final HabitIcon icon;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: selected ? scheme.primaryContainer : scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.input),
        side: BorderSide(
          width: selected ? 1.5 : 1,
          color: selected ? scheme.primary : scheme.outlineVariant,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Icon(habitIconData(icon), size: 20, color: scheme.onSurface),
        ),
      ),
    );
  }
}
