import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Routine'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Small steps, every day.'**
  String get appTagline;

  /// No description provided for @todayGreeting.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name}'**
  String todayGreeting(String name);

  /// No description provided for @habitsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{All habits done for today} =1{One habit left today} other{{count} habits left today}}'**
  String habitsLeft(int count);

  /// No description provided for @streakDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day streak} other{{count} day streak}}'**
  String streakDays(int count);

  /// No description provided for @howAreYouFeeling.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling?'**
  String get howAreYouFeeling;

  /// No description provided for @addHabit.
  ///
  /// In en, this message translates to:
  /// **'Add habit'**
  String get addHabit;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navJournal.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get navJournal;

  /// No description provided for @navStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get navStats;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @todaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'A little progress is still progress.'**
  String get todaySubtitle;

  /// No description provided for @dailyProgress.
  ///
  /// In en, this message translates to:
  /// **'DAILY PROGRESS'**
  String get dailyProgress;

  /// No description provided for @progressStart.
  ///
  /// In en, this message translates to:
  /// **'A fresh start'**
  String get progressStart;

  /// No description provided for @progressSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady progress'**
  String get progressSteady;

  /// No description provided for @progressDone.
  ///
  /// In en, this message translates to:
  /// **'All done today'**
  String get progressDone;

  /// No description provided for @habitsCheckedOff.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No habits checked off yet} =1{1 habit checked off} other{{count} habits checked off}}'**
  String habitsCheckedOff(int count);

  /// No description provided for @progressOf.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total}'**
  String progressOf(int completed, int total);

  /// No description provided for @yourHabits.
  ///
  /// In en, this message translates to:
  /// **'Your habits'**
  String get yourHabits;

  /// No description provided for @noHabitsYet.
  ///
  /// In en, this message translates to:
  /// **'No habits yet'**
  String get noHabitsYet;

  /// No description provided for @noHabitsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One small habit is a good place to start.'**
  String get noHabitsSubtitle;

  /// No description provided for @moodSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A moment to notice how today feels.'**
  String get moodSubtitle;

  /// No description provided for @moodGreat.
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get moodGreat;

  /// No description provided for @moodGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get moodGood;

  /// No description provided for @moodOkay.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get moodOkay;

  /// No description provided for @moodLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get moodLow;

  /// No description provided for @moodBad.
  ///
  /// In en, this message translates to:
  /// **'Bad'**
  String get moodBad;

  /// No description provided for @moodNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note · optional'**
  String get moodNoteLabel;

  /// No description provided for @moodNoteHint.
  ///
  /// In en, this message translates to:
  /// **'What\'s on your mind?'**
  String get moodNoteHint;

  /// No description provided for @saveCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Save check-in'**
  String get saveCheckIn;

  /// No description provided for @stepOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String stepOfTotal(int step, int total);

  /// No description provided for @makeItYours.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get makeItYours;

  /// No description provided for @makeItYoursSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a name, an icon, and a color for your habit.'**
  String get makeItYoursSubtitle;

  /// No description provided for @habitNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Habit name'**
  String get habitNameLabel;

  /// No description provided for @habitNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Evening stretch'**
  String get habitNameHint;

  /// No description provided for @chooseIcon.
  ///
  /// In en, this message translates to:
  /// **'Choose an icon'**
  String get chooseIcon;

  /// No description provided for @chooseColor.
  ///
  /// In en, this message translates to:
  /// **'Choose a color'**
  String get chooseColor;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @findYourRhythm.
  ///
  /// In en, this message translates to:
  /// **'Find your rhythm'**
  String get findYourRhythm;

  /// No description provided for @findYourRhythmSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how often you want to make time for this habit.'**
  String get findYourRhythmSubtitle;

  /// No description provided for @frequencyDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get frequencyDaily;

  /// No description provided for @frequencySpecificDays.
  ///
  /// In en, this message translates to:
  /// **'Specific days'**
  String get frequencySpecificDays;

  /// No description provided for @frequencyTimesPerWeek.
  ///
  /// In en, this message translates to:
  /// **'X times per week'**
  String get frequencyTimesPerWeek;

  /// No description provided for @timesPerWeekLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 time per week} other{{count} times per week}}'**
  String timesPerWeekLabel(int count);

  /// No description provided for @chooseDays.
  ///
  /// In en, this message translates to:
  /// **'Choose days'**
  String get chooseDays;

  /// No description provided for @weekdayMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get weekdayMon;

  /// No description provided for @weekdayTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get weekdayTue;

  /// No description provided for @weekdayWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get weekdayWed;

  /// No description provided for @weekdayThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get weekdayThu;

  /// No description provided for @weekdayFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get weekdayFri;

  /// No description provided for @weekdaySat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get weekdaySat;

  /// No description provided for @weekdaySun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get weekdaySun;

  /// No description provided for @makeTimeForIt.
  ///
  /// In en, this message translates to:
  /// **'Make time for it'**
  String get makeTimeForIt;

  /// No description provided for @makeTimeForItSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A gentle reminder can help you get started.'**
  String get makeTimeForItSubtitle;

  /// No description provided for @remindMe.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get remindMe;

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get reminderTime;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startDate;

  /// No description provided for @starts.
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get starts;

  /// No description provided for @keepItFlexible.
  ///
  /// In en, this message translates to:
  /// **'Keep it flexible'**
  String get keepItFlexible;

  /// No description provided for @keepItFlexibleBody.
  ///
  /// In en, this message translates to:
  /// **'You can change the time or turn off the reminder from habit details.'**
  String get keepItFlexibleBody;

  /// No description provided for @saveHabit.
  ///
  /// In en, this message translates to:
  /// **'Save habit'**
  String get saveHabit;

  /// No description provided for @habitNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a habit name'**
  String get habitNameRequired;

  /// No description provided for @chooseAtLeastOneDay.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one day'**
  String get chooseAtLeastOneDay;

  /// No description provided for @habitDetails.
  ///
  /// In en, this message translates to:
  /// **'Habit details'**
  String get habitDetails;

  /// No description provided for @yourRoutine.
  ///
  /// In en, this message translates to:
  /// **'YOUR ROUTINE'**
  String get yourRoutine;

  /// No description provided for @oneDayAtATime.
  ///
  /// In en, this message translates to:
  /// **'One day at a time.'**
  String get oneDayAtATime;

  /// No description provided for @weekdayInitialMon.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get weekdayInitialMon;

  /// No description provided for @weekdayInitialTue.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get weekdayInitialTue;

  /// No description provided for @weekdayInitialWed.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get weekdayInitialWed;

  /// No description provided for @weekdayInitialThu.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get weekdayInitialThu;

  /// No description provided for @weekdayInitialFri.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get weekdayInitialFri;

  /// No description provided for @weekdayInitialSat.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get weekdayInitialSat;

  /// No description provided for @weekdayInitialSun.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get weekdayInitialSun;

  /// No description provided for @percentCompleted.
  ///
  /// In en, this message translates to:
  /// **'{percent}% completed'**
  String percentCompleted(int percent);

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @addNote.
  ///
  /// In en, this message translates to:
  /// **'Add a note'**
  String get addNote;

  /// No description provided for @noteHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Leave my shoes by the door the night before.'**
  String get noteHint;

  /// No description provided for @saveNote.
  ///
  /// In en, this message translates to:
  /// **'Save note'**
  String get saveNote;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @habitSettings.
  ///
  /// In en, this message translates to:
  /// **'HABIT SETTINGS'**
  String get habitSettings;

  /// No description provided for @editHabit.
  ///
  /// In en, this message translates to:
  /// **'Edit habit'**
  String get editHabit;

  /// No description provided for @editHabitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust your routine as your days change.'**
  String get editHabitSubtitle;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @reminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get reminder;

  /// No description provided for @timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeLabel;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @deleteHabit.
  ///
  /// In en, this message translates to:
  /// **'Delete habit'**
  String get deleteHabit;

  /// No description provided for @deleteHabitTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this habit?'**
  String get deleteHabitTitle;

  /// No description provided for @deleteHabitBody.
  ///
  /// In en, this message translates to:
  /// **'{title} and its history will be permanently deleted.'**
  String deleteHabitBody(String title);

  /// No description provided for @keepHabit.
  ///
  /// In en, this message translates to:
  /// **'Keep habit'**
  String get keepHabit;

  /// No description provided for @journalLabel.
  ///
  /// In en, this message translates to:
  /// **'MOOD JOURNAL'**
  String get journalLabel;

  /// No description provided for @journalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A quiet space to notice how you feel.'**
  String get journalSubtitle;

  /// No description provided for @journalEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No entries yet'**
  String get journalEmptyTitle;

  /// No description provided for @journalEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Log how you feel today. A few words are enough.'**
  String get journalEmptyBody;

  /// No description provided for @logYourMood.
  ///
  /// In en, this message translates to:
  /// **'Log your mood'**
  String get logYourMood;

  /// No description provided for @statsActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Your activity'**
  String get statsActivityTitle;

  /// No description provided for @statsActivitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Notice what\'s becoming a routine.'**
  String get statsActivitySubtitle;

  /// No description provided for @completionLabel.
  ///
  /// In en, this message translates to:
  /// **'COMPLETION'**
  String get completionLabel;

  /// No description provided for @last7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get last7Days;

  /// No description provided for @dailyHabitsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Daily habits completed'**
  String get dailyHabitsCompleted;

  /// No description provided for @bestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get bestStreak;

  /// No description provided for @totalCheckIns.
  ///
  /// In en, this message translates to:
  /// **'Total check-ins'**
  String get totalCheckIns;

  /// No description provided for @daysCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String daysCount(int count);

  /// No description provided for @viewHeatmap.
  ///
  /// In en, this message translates to:
  /// **'View heatmap'**
  String get viewHeatmap;

  /// No description provided for @yourProgress.
  ///
  /// In en, this message translates to:
  /// **'YOUR PROGRESS'**
  String get yourProgress;

  /// No description provided for @statsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Small habits add up, one day at a time.'**
  String get statsEmptySubtitle;

  /// No description provided for @statsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No stats yet'**
  String get statsEmptyTitle;

  /// No description provided for @statsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Check off a habit to start seeing patterns in your routine.'**
  String get statsEmptyBody;

  /// No description provided for @goToToday.
  ///
  /// In en, this message translates to:
  /// **'Go to Today'**
  String get goToToday;

  /// No description provided for @heatmapTitle.
  ///
  /// In en, this message translates to:
  /// **'Habit heatmap'**
  String get heatmapTitle;

  /// No description provided for @heatmapSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A quiet look at the past five weeks.'**
  String get heatmapSubtitle;

  /// No description provided for @dateRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get dateRangeLabel;

  /// No description provided for @last5Weeks.
  ///
  /// In en, this message translates to:
  /// **'Last 5 weeks'**
  String get last5Weeks;

  /// No description provided for @heatmapLess.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get heatmapLess;

  /// No description provided for @heatmapMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get heatmapMore;

  /// No description provided for @heatmapCaption.
  ///
  /// In en, this message translates to:
  /// **'Darker days show more habits completed. Blank days are a normal part of any routine.'**
  String get heatmapCaption;

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Make Routine fit the way you live.'**
  String get settingsSubtitle;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// No description provided for @allowHabitNotifications.
  ///
  /// In en, this message translates to:
  /// **'Allow habit notifications'**
  String get allowHabitNotifications;

  /// No description provided for @themeSummarySystem.
  ///
  /// In en, this message translates to:
  /// **'System theme'**
  String get themeSummarySystem;

  /// No description provided for @themeSummaryLight.
  ///
  /// In en, this message translates to:
  /// **'Light theme'**
  String get themeSummaryLight;

  /// No description provided for @themeSummaryDark.
  ///
  /// In en, this message translates to:
  /// **'Dark theme'**
  String get themeSummaryDark;

  /// No description provided for @languageSummarySystem.
  ///
  /// In en, this message translates to:
  /// **'System language'**
  String get languageSummarySystem;

  /// No description provided for @settingsOfflineInfo.
  ///
  /// In en, this message translates to:
  /// **'Your routines and journal stay on this device.'**
  String get settingsOfflineInfo;

  /// No description provided for @preferencesLabel.
  ///
  /// In en, this message translates to:
  /// **'PREFERENCES'**
  String get preferencesLabel;

  /// No description provided for @matchThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Match this device'**
  String get matchThisDevice;

  /// No description provided for @appearanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how Routine looks on this device.'**
  String get appearanceSubtitle;

  /// No description provided for @themeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeLabel;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set the language used across Routine.'**
  String get languageSubtitle;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageArabicSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get languageArabicSubtitle;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @languageInfo.
  ///
  /// In en, this message translates to:
  /// **'Choosing Arabic switches the interface to right-to-left. Charts and numbers keep their left-to-right order.'**
  String get languageInfo;

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Habit reminders'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Gentle nudges for your scheduled habits.'**
  String get reminderChannelDescription;

  /// No description provided for @reminderNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'A small step is enough.'**
  String get reminderNotificationBody;

  /// No description provided for @notificationsBlocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications are turned off for Routine. Enable them in your device settings.'**
  String get notificationsBlocked;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
