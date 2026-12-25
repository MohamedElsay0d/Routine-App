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

  @override
  String get goodMorning => 'صباح الخير';

  @override
  String get todaySubtitle => 'تقدّم صغير لا يزال تقدّمًا.';

  @override
  String get dailyProgress => 'التقدم اليومي';

  @override
  String get progressStart => 'بداية جديدة';

  @override
  String get progressSteady => 'تقدّم ثابت';

  @override
  String get progressDone => 'خلصت النهارده';

  @override
  String habitsCheckedOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أنجزت $count عادة',
      many: 'أنجزت $count عادة',
      few: 'أنجزت $count عادات',
      two: 'أنجزت عادتين',
      one: 'أنجزت عادة واحدة',
      zero: 'لسه ما أنجزتش حاجة',
    );
    return '$_temp0';
  }

  @override
  String progressOf(int completed, int total) {
    return '$completed من $total';
  }

  @override
  String get yourHabits => 'عاداتك';

  @override
  String get noHabitsYet => 'لسه مفيش عادات';

  @override
  String get noHabitsSubtitle => 'عادة صغيرة واحدة بداية كويسة.';

  @override
  String get moodSubtitle => 'لحظة صغيرة تاخد بالك فيها من إحساسك النهارده.';

  @override
  String get moodGreat => 'روعة';

  @override
  String get moodGood => 'كويس';

  @override
  String get moodOkay => 'عادي';

  @override
  String get moodLow => 'مضايق';

  @override
  String get moodBad => 'زعلان';

  @override
  String get moodNoteLabel => 'ملاحظة · اختياري';

  @override
  String get moodNoteHint => 'في إيه على بالك؟';

  @override
  String get saveCheckIn => 'سجّل حالتك';

  @override
  String stepOfTotal(int step, int total) {
    return 'خطوة $step من $total';
  }

  @override
  String get makeItYours => 'خلّيها على ذوقك';

  @override
  String get makeItYoursSubtitle => 'اختار اسم، أيقونة، ولون لعادتك.';

  @override
  String get habitNameLabel => 'اسم العادة';

  @override
  String get habitNameHint => 'مثلاً: تمدد قبل النوم';

  @override
  String get chooseIcon => 'اختار أيقونة';

  @override
  String get chooseColor => 'اختار لون';

  @override
  String get continueAction => 'كمّل';

  @override
  String get findYourRhythm => 'لاقي إيقاعك';

  @override
  String get findYourRhythmSubtitle =>
      'اختار كل قد إيه عايز تخصص وقت للعادة دي.';

  @override
  String get frequencyDaily => 'كل يوم';

  @override
  String get frequencySpecificDays => 'أيام محددة';

  @override
  String get frequencyTimesPerWeek => 'X مرات في الأسبوع';

  @override
  String timesPerWeekLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرة في الأسبوع',
      many: '$count مرة في الأسبوع',
      few: '$count مرات في الأسبوع',
      two: 'مرتين في الأسبوع',
      one: 'مرة واحدة في الأسبوع',
    );
    return '$_temp0';
  }

  @override
  String get chooseDays => 'اختار الأيام';

  @override
  String get weekdayMon => 'اثنين';

  @override
  String get weekdayTue => 'ثلاثاء';

  @override
  String get weekdayWed => 'أربعاء';

  @override
  String get weekdayThu => 'خميس';

  @override
  String get weekdayFri => 'جمعة';

  @override
  String get weekdaySat => 'سبت';

  @override
  String get weekdaySun => 'أحد';

  @override
  String get makeTimeForIt => 'خصّص لها وقت';

  @override
  String get makeTimeForItSubtitle => 'تنبيه بسيط يساعدك تبدأ.';

  @override
  String get remindMe => 'فكّرني';

  @override
  String get reminderTime => 'وقت التذكير';

  @override
  String get startDate => 'تاريخ البدء';

  @override
  String get starts => 'يبدأ';

  @override
  String get keepItFlexible => 'خليها مرنة';

  @override
  String get keepItFlexibleBody =>
      'تقدر تغيّر الوقت أو تقفل التذكير من تفاصيل العادة.';

  @override
  String get saveHabit => 'احفظ العادة';

  @override
  String get habitNameRequired => 'اكتب اسم العادة الأول';

  @override
  String get chooseAtLeastOneDay => 'اختار يوم واحد على الأقل';

  @override
  String get habitDetails => 'تفاصيل العادة';

  @override
  String get yourRoutine => 'روتينك';

  @override
  String get oneDayAtATime => 'يوم بيوم.';

  @override
  String get weekdayInitialMon => 'ن';

  @override
  String get weekdayInitialTue => 'ث';

  @override
  String get weekdayInitialWed => 'ر';

  @override
  String get weekdayInitialThu => 'خ';

  @override
  String get weekdayInitialFri => 'ج';

  @override
  String get weekdayInitialSat => 'س';

  @override
  String get weekdayInitialSun => 'ح';

  @override
  String percentCompleted(int percent) {
    return '$percent% مكتمل';
  }

  @override
  String get notes => 'ملاحظات';

  @override
  String get addNote => 'ضيف ملاحظة';

  @override
  String get noteHint => 'مثلاً: سيب الجزمة عند الباب من بالليل.';

  @override
  String get saveNote => 'احفظ الملاحظة';

  @override
  String get edit => 'تعديل';

  @override
  String get delete => 'حذف';

  @override
  String get habitSettings => 'إعدادات العادة';

  @override
  String get editHabit => 'تعديل العادة';

  @override
  String get editHabitSubtitle => 'ظبّط روتينك على ما أيامك بتتغيّر.';

  @override
  String get frequency => 'التكرار';

  @override
  String get done => 'تم';

  @override
  String get reminder => 'تذكير';

  @override
  String get timeLabel => 'الوقت';

  @override
  String get saveChanges => 'احفظ التعديلات';

  @override
  String get deleteHabit => 'احذف العادة';

  @override
  String get deleteHabitTitle => 'تحذف العادة دي؟';

  @override
  String deleteHabitBody(String title) {
    return 'هيتم حذف $title وكل تاريخها نهائيًا.';
  }

  @override
  String get keepHabit => 'خلّيها';

  @override
  String get journalLabel => 'يوميات المزاج';

  @override
  String get journalSubtitle => 'مساحة هادية تاخد بالك فيها من إحساسك.';

  @override
  String get journalEmptyTitle => 'لسه مفيش يوميات';

  @override
  String get journalEmptyBody => 'سجّل إحساسك النهارده. كلمتين كفاية.';

  @override
  String get logYourMood => 'سجّل إحساسك';

  @override
  String get statsActivityTitle => 'نشاطك';

  @override
  String get statsActivitySubtitle => 'خد بالك إيه اللي بقى روتين في يومك.';

  @override
  String get completionLabel => 'نسبة الإنجاز';

  @override
  String get last7Days => 'آخر 7 أيام';

  @override
  String get dailyHabitsCompleted => 'العادات المكتملة يوميًا';

  @override
  String get bestStreak => 'أطول سلسلة';

  @override
  String get totalCheckIns => 'إجمالي الإنجازات';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يوم',
      few: '$count أيام',
      two: 'يومين',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get viewHeatmap => 'اعرض الخريطة الحرارية';

  @override
  String get yourProgress => 'تقدّمك';

  @override
  String get statsEmptySubtitle => 'العادات الصغيرة بتتجمع، يوم ورا يوم.';

  @override
  String get statsEmptyTitle => 'لسه مفيش إحصائيات';

  @override
  String get statsEmptyBody => 'علّم على عادة عشان تبدأ تلاحظ أنماط في يومك.';

  @override
  String get goToToday => 'روح لليوم';

  @override
  String get heatmapTitle => 'الخريطة الحرارية للعادات';

  @override
  String get heatmapSubtitle => 'نظرة هادية على آخر 5 أسابيع.';

  @override
  String get dateRangeLabel => 'الفترة الزمنية';

  @override
  String get last5Weeks => 'آخر 5 أسابيع';

  @override
  String get heatmapLess => 'أقل';

  @override
  String get heatmapMore => 'أكثر';

  @override
  String get heatmapCaption =>
      'الأيام الغامقة معناها عادات أكتر اتعملت. الأيام الفاضية حاجة طبيعية في أي روتين.';

  @override
  String get settingsSubtitle => 'خلّي روتين على مقاس يومك.';

  @override
  String get appearance => 'المظهر';

  @override
  String get language => 'اللغة';

  @override
  String get reminders => 'التذكيرات';

  @override
  String get allowHabitNotifications => 'اسمح بإشعارات العادات';

  @override
  String get themeSummarySystem => 'ثيم النظام';

  @override
  String get themeSummaryLight => 'الثيم الفاتح';

  @override
  String get themeSummaryDark => 'الثيم الغامق';

  @override
  String get languageSummarySystem => 'لغة النظام';

  @override
  String get settingsOfflineInfo => 'عاداتك ويومياتك محفوظين على الجهاز ده بس.';

  @override
  String get preferencesLabel => 'التفضيلات';

  @override
  String get matchThisDevice => 'زي إعدادات الجهاز';

  @override
  String get appearanceSubtitle => 'اختار شكل روتين على الجهاز ده.';

  @override
  String get themeLabel => 'الثيم';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'غامق';

  @override
  String get languageSubtitle => 'اختار اللغة اللي روتين هيشتغل بيها.';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageArabicSubtitle => 'Arabic';

  @override
  String get languageSystem => 'النظام';

  @override
  String get languageInfo =>
      'اختيار العربية بيحوّل الواجهة من اليمين للشمال. الرسوم البيانية والأرقام بتفضل بترتيبها من الشمال لليمين.';

  @override
  String get reminderChannelName => 'تذكيرات العادات';

  @override
  String get reminderChannelDescription => 'تنبيهات لطيفة لعاداتك في مواعيدها.';

  @override
  String get reminderNotificationBody => 'خطوة صغيرة كفاية.';

  @override
  String get notificationsBlocked =>
      'الإشعارات مقفولة لروتين. فعّلها من إعدادات الجهاز.';

  @override
  String get openSettings => 'افتح الإعدادات';
}
