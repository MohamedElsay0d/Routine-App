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

  @override
  String stepOfTotal(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get makeItYours => 'Make it yours';

  @override
  String get makeItYoursSubtitle =>
      'Pick a name, an icon, and a color for your habit.';

  @override
  String get habitNameLabel => 'Habit name';

  @override
  String get habitNameHint => 'e.g. Evening stretch';

  @override
  String get chooseIcon => 'Choose an icon';

  @override
  String get chooseColor => 'Choose a color';

  @override
  String get continueAction => 'Continue';

  @override
  String get findYourRhythm => 'Find your rhythm';

  @override
  String get findYourRhythmSubtitle =>
      'Choose how often you want to make time for this habit.';

  @override
  String get frequencyDaily => 'Daily';

  @override
  String get frequencySpecificDays => 'Specific days';

  @override
  String get frequencyTimesPerWeek => 'X times per week';

  @override
  String timesPerWeekLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times per week',
      one: '1 time per week',
    );
    return '$_temp0';
  }

  @override
  String get chooseDays => 'Choose days';

  @override
  String get weekdayMon => 'Mon';

  @override
  String get weekdayTue => 'Tue';

  @override
  String get weekdayWed => 'Wed';

  @override
  String get weekdayThu => 'Thu';

  @override
  String get weekdayFri => 'Fri';

  @override
  String get weekdaySat => 'Sat';

  @override
  String get weekdaySun => 'Sun';

  @override
  String get makeTimeForIt => 'Make time for it';

  @override
  String get makeTimeForItSubtitle =>
      'A gentle reminder can help you get started.';

  @override
  String get remindMe => 'Remind me';

  @override
  String get reminderTime => 'Reminder time';

  @override
  String get startDate => 'Start date';

  @override
  String get starts => 'Starts';

  @override
  String get keepItFlexible => 'Keep it flexible';

  @override
  String get keepItFlexibleBody =>
      'You can change the time or turn off the reminder from habit details.';

  @override
  String get saveHabit => 'Save habit';

  @override
  String get habitNameRequired => 'Please enter a habit name';

  @override
  String get chooseAtLeastOneDay => 'Choose at least one day';

  @override
  String get habitDetails => 'Habit details';

  @override
  String get yourRoutine => 'YOUR ROUTINE';

  @override
  String get oneDayAtATime => 'One day at a time.';

  @override
  String get weekdayInitialMon => 'M';

  @override
  String get weekdayInitialTue => 'T';

  @override
  String get weekdayInitialWed => 'W';

  @override
  String get weekdayInitialThu => 'T';

  @override
  String get weekdayInitialFri => 'F';

  @override
  String get weekdayInitialSat => 'S';

  @override
  String get weekdayInitialSun => 'S';

  @override
  String percentCompleted(int percent) {
    return '$percent% completed';
  }

  @override
  String get notes => 'Notes';

  @override
  String get addNote => 'Add a note';

  @override
  String get noteHint => 'e.g. Leave my shoes by the door the night before.';

  @override
  String get saveNote => 'Save note';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get habitSettings => 'HABIT SETTINGS';

  @override
  String get editHabit => 'Edit habit';

  @override
  String get editHabitSubtitle => 'Adjust your routine as your days change.';

  @override
  String get frequency => 'Frequency';

  @override
  String get done => 'Done';

  @override
  String get reminder => 'Reminder';

  @override
  String get timeLabel => 'Time';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get deleteHabit => 'Delete habit';

  @override
  String get deleteHabitTitle => 'Delete this habit?';

  @override
  String deleteHabitBody(String title) {
    return '$title and its history will be permanently deleted.';
  }

  @override
  String get keepHabit => 'Keep habit';

  @override
  String get journalLabel => 'MOOD JOURNAL';

  @override
  String get journalSubtitle => 'A quiet space to notice how you feel.';

  @override
  String get journalEmptyTitle => 'No entries yet';

  @override
  String get journalEmptyBody =>
      'Log how you feel today. A few words are enough.';

  @override
  String get logYourMood => 'Log your mood';

  @override
  String get statsActivityTitle => 'Your activity';

  @override
  String get statsActivitySubtitle => 'Notice what\'s becoming a routine.';

  @override
  String get completionLabel => 'COMPLETION';

  @override
  String get last7Days => 'Last 7 days';

  @override
  String get dailyHabitsCompleted => 'Daily habits completed';

  @override
  String get bestStreak => 'Best streak';

  @override
  String get totalCheckIns => 'Total check-ins';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get viewHeatmap => 'View heatmap';

  @override
  String get yourProgress => 'YOUR PROGRESS';

  @override
  String get statsEmptySubtitle => 'Small habits add up, one day at a time.';

  @override
  String get statsEmptyTitle => 'No stats yet';

  @override
  String get statsEmptyBody =>
      'Check off a habit to start seeing patterns in your routine.';

  @override
  String get goToToday => 'Go to Today';

  @override
  String get heatmapTitle => 'Habit heatmap';

  @override
  String get heatmapSubtitle => 'A quiet look at the past five weeks.';

  @override
  String get dateRangeLabel => 'Date range';

  @override
  String get last5Weeks => 'Last 5 weeks';

  @override
  String get heatmapLess => 'Less';

  @override
  String get heatmapMore => 'More';

  @override
  String get heatmapCaption =>
      'Darker days show more habits completed. Blank days are a normal part of any routine.';

  @override
  String get settingsSubtitle => 'Make Routine fit the way you live.';

  @override
  String get appearance => 'Appearance';

  @override
  String get language => 'Language';

  @override
  String get reminders => 'Reminders';

  @override
  String get allowHabitNotifications => 'Allow habit notifications';

  @override
  String get themeSummarySystem => 'System theme';

  @override
  String get themeSummaryLight => 'Light theme';

  @override
  String get themeSummaryDark => 'Dark theme';

  @override
  String get languageSummarySystem => 'System language';

  @override
  String get settingsOfflineInfo =>
      'Your routines and journal stay on this device.';

  @override
  String get preferencesLabel => 'PREFERENCES';

  @override
  String get matchThisDevice => 'Match this device';

  @override
  String get appearanceSubtitle => 'Choose how Routine looks on this device.';

  @override
  String get themeLabel => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageSubtitle => 'Set the language used across Routine.';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageArabicSubtitle => 'Arabic';

  @override
  String get languageSystem => 'System';

  @override
  String get languageInfo =>
      'Choosing Arabic switches the interface to right-to-left. Charts and numbers keep their left-to-right order.';

  @override
  String get reminderChannelName => 'Habit reminders';

  @override
  String get reminderChannelDescription =>
      'Gentle nudges for your scheduled habits.';

  @override
  String get reminderNotificationBody => 'A small step is enough.';

  @override
  String get notificationsBlocked =>
      'Notifications are turned off for Routine. Enable them in your device settings.';

  @override
  String get openSettings => 'Open settings';
}
