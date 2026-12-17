// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'روتين';

  @override
  String get appTagline => 'خطوات صغيرة، كل يوم.';

  @override
  String todayGreeting(String name) {
    return 'صباح الخير، $name';
  }

  @override
  String habitsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فاضل $count عادة',
      many: 'فاضل $count عادة',
      few: 'فاضل $count عادات',
      two: 'فاضلتين عادتين',
      one: 'فاضلة عادة واحدة',
      zero: 'خلصت كل عادات النهارده',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم متواصل',
      many: '$count يوم متواصل',
      few: '$count أيام متواصلة',
      two: 'يومين متواصلين',
      one: 'يوم واحد متواصل',
    );
    return '$_temp0';
  }

  @override
  String get howAreYouFeeling => 'حاسس ايه النهارده؟';

  @override
  String get addHabit => 'إضافة عادة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get navToday => 'النهارده';

  @override
  String get navJournal => 'اليوميات';

  @override
  String get navStats => 'الإحصائيات';

  @override
  String get navSettings => 'الإعدادات';
}
