// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Routine';

  @override
  String get appTagline => 'Small steps, every day.';

  @override
  String todayGreeting(String name) {
    return 'Good morning, $name';
  }

  @override
  String habitsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count habits left today',
      one: 'One habit left today',
      zero: 'All habits done for today',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count day streak',
      one: '1 day streak',
    );
    return '$_temp0';
  }

  @override
  String get howAreYouFeeling => 'How are you feeling?';

  @override
  String get addHabit => 'Add habit';

  @override
  String get cancel => 'Cancel';

  @override
  String get navToday => 'Today';

  @override
  String get navJournal => 'Journal';

  @override
  String get navStats => 'Stats';

  @override
  String get navSettings => 'Settings';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get todaySubtitle => 'A little progress is still progress.';

  @override
  String get dailyProgress => 'DAILY PROGRESS';

  @override
  String get progressStart => 'A fresh start';

  @override
  String get progressSteady => 'Steady progress';

  @override
  String get progressDone => 'All done today';

  @override
  String habitsCheckedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count habits checked off',
      one: '1 habit checked off',
      zero: 'No habits checked off yet',
    );
    return '$_temp0';
  }

  @override
  String progressOf(int completed, int total) {
    return '$completed of $total';
  }

  @override
  String get yourHabits => 'Your habits';

  @override
  String get noHabitsYet => 'No habits yet';

  @override
  String get noHabitsSubtitle => 'One small habit is a good place to start.';

  @override
  String get moodSubtitle => 'A moment to notice how today feels.';

  @override
  String get moodGreat => 'Great';

  @override
  String get moodGood => 'Good';

  @override
  String get moodOkay => 'Okay';

  @override
  String get moodLow => 'Low';

  @override
  String get moodBad => 'Bad';

  @override
  String get moodNoteLabel => 'Note · optional';

  @override
  String get moodNoteHint => 'What\'s on your mind?';

  @override
  String get saveCheckIn => 'Save check-in';
}
