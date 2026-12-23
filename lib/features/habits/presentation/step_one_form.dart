import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_palette.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';
import 'package:routine_app/features/habits/presentation/widgets/color_dot.dart';
import 'package:routine_app/features/habits/presentation/widgets/icon_tile.dart';

class StepOneForm extends StatelessWidget {
  const StepOneForm({
    super.key,
    required this.nameController,
    required this.selectedIcon,
    required this.selectedAccentIndex,
    required this.onIconSelected,
    required this.onAccentSelected,
  });

  final TextEditingController nameController;
  final HabitIcon selectedIcon;
  final int selectedAccentIndex;
  final ValueChanged<HabitIcon> onIconSelected;
  final ValueChanged<int> onAccentSelected;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);
    final palette = theme.extension<AppPalette>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.habitNameLabel,
          style: text.labelMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.space8),
        TextField(
          controller: nameController,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            hintText: l10n.habitNameHint,
            filled: true,
            fillColor: scheme.surface,
          ),
          onTapOutside: (event) {
            FocusScope.of(context).unfocus();
          },
        ),
        const SizedBox(height: AppSpacing.space24),
        Text(l10n.chooseIcon, style: text.titleMedium),
        const SizedBox(height: AppSpacing.space12),
        GridView.count(
          crossAxisCount: 6,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: AppSpacing.space8,
          mainAxisSpacing: AppSpacing.space8,
          children: [
            for (final icon in HabitIcon.values)
              IconTile(
                icon: icon,
                selected: icon == selectedIcon,
                onTap: () => onIconSelected(icon),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.space24),
        Text(l10n.chooseColor, style: text.titleMedium),
        const SizedBox(height: AppSpacing.space12),
        Row(
          spacing: AppSpacing.space12,
          children: [
            for (int index = 0; index < 6; index++)
              ColorDot(
                color: palette.habitAccents[index],
                selected: index == selectedAccentIndex,
                onTap: () => onAccentSelected(index),
              ),
          ],
        ),
      ],
    );
  }
}
