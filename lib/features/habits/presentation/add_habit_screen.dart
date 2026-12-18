import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/core/utils/date_key.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';
import 'package:routine_app/features/habits/presentation/step_one_form.dart';
import 'package:routine_app/features/habits/presentation/step_three_form.dart';
import 'package:routine_app/features/habits/presentation/step_two_form.dart';
import 'package:routine_app/features/today/presentation/today_view_model.dart';

class AddHabitScreen extends StatefulWidget {
  const AddHabitScreen({super.key});

  @override
  State<AddHabitScreen> createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends State<AddHabitScreen> {
  static const int _totalSteps = 3;

  int _step = 0;
  final TextEditingController _nameController = TextEditingController();
  HabitIcon _icon = HabitIcon.leaf;
  int _accentIndex = 0;
  HabitFrequency _frequency = HabitFrequency.daily;
  final Set<int> _weekDays = <int>{
    DateTime.monday,
    DateTime.wednesday,
    DateTime.friday,
  };
  bool _reminderEnabled = true;
  TimeOfDay _reminderTime = const TimeOfDay(hour: 19, minute: 30);
  DateTime _startDate = dateOnly(DateTime.now());
  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _handleBack() {
    if (_step > 0) {
      setState(() => _step -= 1);
    } else {
      context.pop();
    }
  }

  void _nextStep() {
    setState(() => _step += 1);
  }

  Future<void> _saveHabit() async {
    final l10n = AppLocalizations.of(context);
    final String title = _nameController.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.habitNameRequired)));
      return;
    }
    if (_frequency == HabitFrequency.specificDays && _weekDays.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.chooseAtLeastOneDay)));
      return;
    }
    final Set<int> weekDays = _frequency == HabitFrequency.daily
        ? <int>{1, 2, 3, 4, 5, 6, 7}
        : Set<int>.of(_weekDays);
    final HabitModel habit = HabitModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      icon: _icon,
      accentIndex: _accentIndex,
      weekDays: weekDays,
      createdAt: _startDate,
      remainderMinutes: _reminderEnabled
          ? _reminderTime.hour * 60 + _reminderTime.minute
          : null,
    );
    await context.read<TodayViewModel>().addHabit(habit);
    if (!mounted) return;
    context.pop();
  }

  Future<void> _pickReminderTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _reminderTime,
    );
    if (!mounted || picked == null) return;
    setState(() {
      _reminderTime = picked;
    });
  }

  Future<void> _pickStartDate() async {
    final DateTime today = dateOnly(DateTime.now());
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _startDate.isBefore(today) ? today : _startDate,
      firstDate: today,
      lastDate: DateTime(today.year + 1, today.month, today.day),
    );
    if (!mounted || picked == null) return;
    setState(() => _startDate = dateOnly(picked));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);

    final titles = <String>[
      l10n.makeItYours,
      l10n.findYourRhythm,
      l10n.makeTimeForIt,
    ];
    final subtitles = <String>[
      l10n.makeItYoursSubtitle,
      l10n.findYourRhythmSubtitle,
      l10n.makeTimeForItSubtitle,
    ];

    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (!didPop && _step > 0) {
          setState(() => _step -= 1);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: _handleBack,
            icon: const Icon(Icons.arrow_back),
          ),
          title: Text(l10n.addHabit),
        ),
        body: SafeArea(
          top: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.space20,
                  AppSpacing.space8,
                  AppSpacing.space20,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: AppSpacing.space8,
                      children: [
                        for (var i = 0; i < _totalSteps; i++)
                          Expanded(
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              height: 4,
                              decoration: BoxDecoration(
                                color: i <= _step
                                    ? scheme.primary
                                    : scheme.outlineVariant,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.full,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.space8),
                    Text(
                      l10n.stepOfTotal(_step + 1, _totalSteps),
                      style: text.labelSmall?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.space20,
                    AppSpacing.space24,
                    AppSpacing.space20,
                    AppSpacing.space24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(titles[_step], style: text.headlineMedium),
                      const SizedBox(height: AppSpacing.space8),
                      Text(
                        subtitles[_step],
                        style: text.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      // Screen One
                      if (_step == 0) ...[
                        const SizedBox(height: AppSpacing.space24),
                        StepOneForm(
                          nameController: _nameController,
                          selectedIcon: _icon,
                          selectedAccentIndex: _accentIndex,
                          onIconSelected: (HabitIcon icon) => setState(() {
                            _icon = icon;
                          }),
                          onAccentSelected: (int index) => setState(() {
                            _accentIndex = index;
                          }),
                        ),
                      ],
                      // Screen Two
                      if (_step == 1) ...[
                        const SizedBox(height: AppSpacing.space24),
                        StepTwoForm(
                          frequency: _frequency,
                          onFrequencyChanged: (HabitFrequency value) =>
                              setState(() {
                                _frequency = value;
                              }),
                          weekDays: _weekDays,
                          onWeekDayToggled: (int day) => setState(() {
                            if (_weekDays.contains(day)) {
                              _weekDays.remove(day);
                            } else {
                              _weekDays.add(day);
                            }
                          }),
                        ),
                      ],
                      // Screen Three
                      if (_step == 2) ...[
                        const SizedBox(height: AppSpacing.space24),
                        StepThreeForm(
                          reminderEnabled: _reminderEnabled,
                          onReminderChanged: (bool value) => setState(() {
                            _reminderEnabled = value;
                          }),
                          onReminderTimeTap: _pickReminderTime,
                          reminderTime: _reminderTime,
                          startDate: _startDate,
                          onStartDateTap: _pickStartDate,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.space20,
                  AppSpacing.space12,
                  AppSpacing.space20,
                  AppSpacing.space20,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _step < _totalSteps - 1 ? _nextStep : _saveHabit,
                    child: Text(
                      _step < _totalSteps - 1
                          ? l10n.continueAction
                          : l10n.saveHabit,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
