import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_palette.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';

/// Dev-only screen that renders one of every themed component.
///
/// Goal: prove the tokens are wired correctly. Every color here comes from
/// `Theme.of(context)` (ColorScheme or AppPalette) - no hex values.
class KitchenSinkScreen extends StatefulWidget {
  const KitchenSinkScreen({
    required this.onToggleTheme,
    required this.onToggleLocale,
    super.key,
  });

  final VoidCallback onToggleTheme;
  final VoidCallback onToggleLocale;

  @override
  State<KitchenSinkScreen> createState() => _KitchenSinkScreenState();
}

class _KitchenSinkScreenState extends State<KitchenSinkScreen> {
  int _navIndex = 0;
  int _selectedDay = 1;
  int _selectedMood = 3;

  static const List<_HabitDemo> _habits = <_HabitDemo>[
    _HabitDemo(
      title: 'Drink water',
      subtitle: '8 glasses · All day',
      icon: Icons.water_drop_outlined,
      done: true,
    ),
    _HabitDemo(
      title: 'Meditate',
      subtitle: '10 minutes · Morning',
      icon: Icons.self_improvement,
      done: true,
    ),
    _HabitDemo(
      title: 'Walk outside',
      subtitle: '20 minutes · Afternoon',
      icon: Icons.eco_outlined,
      done: true,
    ),
    _HabitDemo(
      title: 'Read 10 pages',
      subtitle: 'Evening',
      icon: Icons.menu_book_outlined,
      done: false,
    ),
    _HabitDemo(
      title: 'Sleep by 11',
      subtitle: 'Night',
      icon: Icons.bedtime_outlined,
      done: false,
    ),
  ];

  static const List<String> _days = <String>['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  static const List<_MoodDemo> _moods = <_MoodDemo>[
    _MoodDemo('Awful', Icons.sentiment_very_dissatisfied),
    _MoodDemo('Low', Icons.sentiment_dissatisfied),
    _MoodDemo('Okay', Icons.sentiment_neutral),
    _MoodDemo('Good', Icons.sentiment_satisfied_outlined),
    _MoodDemo('Great', Icons.sentiment_very_satisfied),
  ];

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final palette = theme.extension<AppPalette>()!;
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kitchen Sink'),
        actions: <Widget>[
          IconButton(
            onPressed: widget.onToggleLocale,
            tooltip: 'Language',
            icon: const Icon(Icons.translate),
          ),
          IconButton(
            onPressed: widget.onToggleTheme,
            tooltip: 'Toggle theme',
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),
          const SizedBox(width: AppSpacing.space8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.space16,
          AppSpacing.space16,
          AppSpacing.space16,
          AppSpacing.space40 * 2,
        ),
        children: <Widget>[
          _Section(
            title: 'LOCALIZATION',
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.space16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(l10n.appTitle, style: text.titleLarge),
                    const SizedBox(height: AppSpacing.space4),
                    Text(
                      l10n.appTagline,
                      style: text.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space12),
                    Text(l10n.todayGreeting('Mohamed'), style: text.bodyMedium),
                    Text(l10n.habitsLeft(2), style: text.bodyMedium),
                    Text(l10n.streakDays(7), style: text.bodyMedium),
                    Text(l10n.howAreYouFeeling, style: text.bodyMedium),
                    const SizedBox(height: AppSpacing.space12),
                    Wrap(
                      spacing: AppSpacing.space8,
                      runSpacing: AppSpacing.space8,
                      children: <Widget>[
                        Chip(label: Text(l10n.navToday)),
                        Chip(label: Text(l10n.navJournal)),
                        Chip(label: Text(l10n.navStats)),
                        Chip(label: Text(l10n.navSettings)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.space32),
          // ===== TODAY PREVIEW =====
          _Section(
            title: 'TODAY PREVIEW',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('YOUR ROUTINE', style: text.labelSmall),
                const SizedBox(height: AppSpacing.space4),
                Text(l10n.todayGreeting('Mohamed'), style: text.headlineSmall),
                const SizedBox(height: AppSpacing.space4),
                Text(
                  'Small steps, every day.',
                  style: text.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.space16),
                _StreakBadge(streakColor: palette.streak),
                const SizedBox(height: AppSpacing.space16),
                _ProgressCard(trackColor: palette.track),
                const SizedBox(height: AppSpacing.space16),
                Column(
                  children: <Widget>[
                    for (var i = 0; i < _habits.length; i++)
                      Padding(
                        padding: EdgeInsets.only(
                          top: i == 0 ? 0 : AppSpacing.space8,
                        ),
                        child: _HabitTile(
                          habit: _habits[i],
                          accent: palette.habitAccents[i],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.space20),
                Text('How are you feeling?', style: text.titleMedium),
                const SizedBox(height: AppSpacing.space12),
                Row(
                  children: <Widget>[
                    for (var i = 0; i < _moods.length; i++)
                      Expanded(
                        child: _MoodChip(
                          mood: _moods[i],
                          accent: palette.habitAccents[i],
                          selected: _selectedMood == i,
                          onTap: () => setState(() => _selectedMood = i),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.space32),

          // ===== BUTTONS =====
          _Section(
            title: 'BUTTONS',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                FilledButton(
                  onPressed: () => _showSnack('Filled button'),
                  child: const Text('Add habit'),
                ),
                const SizedBox(height: AppSpacing.space12),
                OutlinedButton(
                  onPressed: () => _showSnack('Outlined button'),
                  child: const Text('Cancel'),
                ),
                const SizedBox(height: AppSpacing.space8),
                TextButton(
                  onPressed: () => _showSnack('Text button'),
                  child: const Text('Skip for now'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.space32),

          // ===== INPUTS =====
          const _Section(
            title: 'INPUTS',
            child: Column(
              children: <Widget>[
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Habit name',
                    hintText: 'e.g. Drink water',
                    prefixIcon: Icon(Icons.edit_outlined),
                  ),
                ),
                SizedBox(height: AppSpacing.space16),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Reminder time',
                    hintText: '08:00',
                    errorText: 'This field is required',
                    suffixIcon: Icon(Icons.schedule_outlined),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.space32),

          // ===== SCHEDULE CHIPS =====
          _Section(
            title: 'SCHEDULE',
            child: Wrap(
              spacing: AppSpacing.space8,
              runSpacing: AppSpacing.space8,
              children: <Widget>[
                for (var i = 0; i < _days.length; i++)
                  ChoiceChip(
                    label: Text(_days[i]),
                    selected: _selectedDay == i,
                    onSelected: (_) => setState(() => _selectedDay = i),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.space32),

          // ===== HABIT COLORS =====
          _Section(
            title: 'HABIT COLORS',
            child: Wrap(
              spacing: AppSpacing.space12,
              runSpacing: AppSpacing.space12,
              children: <Widget>[
                for (var i = 0; i < palette.habitAccents.length; i++)
                  Tooltip(
                    message: 'Accent ${i + 1}',
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: palette.habitAccents[i],
                        borderRadius: BorderRadius.circular(AppRadius.input),
                      ),
                      child: i == 0
                          ? Icon(Icons.check, color: scheme.onSurface)
                          : null,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.space32),

          // ===== EMPTY STATE =====
          const _Section(title: 'EMPTY STATE', child: _EmptyState()),
          const SizedBox(height: AppSpacing.space24),
          Text(
            'Every color on this screen comes from Theme.of(context).',
            style: text.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showSnack('Add habit'),
        icon: const Icon(Icons.add),
        label: const Text('Add habit'),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navIndex,
        onDestinationSelected: (index) => setState(() => _navIndex = index),
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.today_outlined),
            selectedIcon: Icon(Icons.today),
            label: 'Today',
          ),
          NavigationDestination(
            icon: Icon(Icons.event_note_outlined),
            selectedIcon: Icon(Icons.event_note),
            label: 'Journal',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Stats',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.space12),
        child,
      ],
    );
  }
}

class _StreakBadge extends StatelessWidget {
  const _StreakBadge({required this.streakColor});

  final Color streakColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space12,
        vertical: AppSpacing.space8,
      ),
      decoration: BoxDecoration(
        color: streakColor.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            Icons.local_fire_department_outlined,
            size: 18,
            color: streakColor,
          ),
          const SizedBox(width: AppSpacing.space4),
          Text('7 day streak', style: theme.textTheme.labelLarge),
        ],
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({required this.trackColor});

  final Color trackColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.space20),
        child: Row(
          children: <Widget>[
            SizedBox(
              width: 88,
              height: 88,
              child: Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: 0.6,
                      strokeWidth: 8,
                      strokeCap: StrokeCap.round,
                      backgroundColor: trackColor,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        '3/5',
                        style: text.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'done',
                        style: text.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.space20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Steady progress', style: text.titleMedium),
                  const SizedBox(height: AppSpacing.space4),
                  Text(
                    '2 habits left today. You are doing great.',
                    style: text.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HabitTile extends StatelessWidget {
  const _HabitTile({required this.habit, required this.accent});

  final _HabitDemo habit;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.space12),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: AppRadius.cardBorder,
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: accent,
              borderRadius: BorderRadius.circular(AppRadius.input),
            ),
            child: Icon(habit.icon, size: 22, color: scheme.onSurface),
          ),
          const SizedBox(width: AppSpacing.space12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  habit.title,
                  style: text.titleMedium?.copyWith(
                    decoration: habit.done ? TextDecoration.lineThrough : null,
                    color: habit.done ? scheme.onSurfaceVariant : null,
                  ),
                ),
                const SizedBox(height: AppSpacing.space4),
                Text(
                  habit.subtitle,
                  style: text.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          _CheckCircle(done: habit.done),
        ],
      ),
    );
  }
}

class _CheckCircle extends StatelessWidget {
  const _CheckCircle({required this.done});

  final bool done;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done ? scheme.primary : Colors.transparent,
        border: done ? null : Border.all(color: scheme.outline, width: 2),
      ),
      child: done ? Icon(Icons.check, size: 18, color: scheme.onPrimary) : null,
    );
  }
}

class _MoodChip extends StatelessWidget {
  const _MoodChip({
    required this.mood,
    required this.accent,
    required this.selected,
    required this.onTap,
  });

  final _MoodDemo mood;
  final Color accent;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Column(
        children: <Widget>[
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: accent,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? scheme.primary : Colors.transparent,
                width: 2,
              ),
            ),
            child: Icon(mood.icon, size: 24, color: scheme.onSurface),
          ),
          const SizedBox(height: AppSpacing.space4),
          Text(
            mood.label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: selected ? scheme.primary : scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.space24),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: AppRadius.cardBorder,
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        children: <Widget>[
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.eco_outlined, color: scheme.primary),
          ),
          const SizedBox(height: AppSpacing.space16),
          Text('No habits yet', style: text.titleMedium),
          const SizedBox(height: AppSpacing.space4),
          Text(
            'Start with one small habit. You can always add more later.',
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.space16),
          OutlinedButton(
            onPressed: () {},
            child: const Text('Create your first habit'),
          ),
        ],
      ),
    );
  }
}

class _HabitDemo {
  const _HabitDemo({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.done,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool done;
}

class _MoodDemo {
  const _MoodDemo(this.label, this.icon);

  final String label;
  final IconData icon;
}
