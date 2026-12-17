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
}
