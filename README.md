<div dir="rtl">

<p align="center">
  <img src="assets/splash/logo.png" alt="شعار روتين Routine" width="120" />
</p>

<h1 align="center">روتين · Routine</h1>

<p align="center">
  <strong>خطوات صغيرة، كل يوم.</strong><br />
  <sub>تطبيق Flutter للعادات اليومية وتدوين المزاج · عربي/إنجليزي · يعمل دون اتصال</sub>
</p>

<p align="center">
  <a href="https://flutter.dev"><img src="https://img.shields.io/badge/Flutter-3.47.5-02569B?style=flat-square&amp;logo=flutter&amp;logoColor=white" alt="Flutter" /></a>
  <a href="https://dart.dev"><img src="https://img.shields.io/badge/Dart-3.13.4-0175C2?style=flat-square&amp;logo=dart&amp;logoColor=white" alt="Dart" /></a>
  <img src="https://img.shields.io/badge/Offline--First-Hive%20CE-2E7D64?style=flat-square" alt="Offline First" />
  <img src="https://img.shields.io/badge/UI-Material%203-F2A65A?style=flat-square" alt="Material 3" />
  <img src="https://img.shields.io/badge/version-0.1.0-2E7D64?style=flat-square" alt="Version" />
</p>

<p align="center">
  <a href="#الصور">الصور</a> ·
  <a href="#المزايا">المزايا</a> ·
  <a href="#التقنيات">التقنيات</a> ·
  <a href="#بنية-المشروع">بنية المشروع</a> ·
  <a href="#البيانات-والحسابات">البيانات والحسابات</a> ·
  <a href="#التشغيل-المحلي">التشغيل</a> ·
  <a href="#بناء-الإصدار">بناء الإصدار</a> ·
  <a href="#الهوية-البصرية-وشاشة-البداية">الهوية</a>
</p>

---

**روتين (Routine)** تطبيق Flutter لإدارة العادات اليومية وتدوين المزاج، بواجهة Material 3 هادئة تدعم العربية (RTL) والإنجليزية (LTR)، والوضعين الفاتح والداكن. صُمّم ليعمل بالكامل دون إنترنت: كل العادات وسجلاتها واليوميات والإعدادات محفوظة محليًا على جهازك، دون حساب أو خادم.

<p align="center">
  <strong>الإصدار الحالي:</strong> <code>0.1.0</code> · <strong>بيئة التطوير:</strong> Flutter <code>3.47.5</code> / Dart <code>3.13.4</code>
</p>

---

## الصور

<p align="center">
  <sub>لقطات من التطبيق بالواجهة العربية والوضع الفاتح.</sub>
</p>

<table align="center">
  <tr>
    <td align="center" width="25%">
      <img src="assets/screenShots/%D8%A7%D9%84%D9%86%D9%87%D8%A7%D8%B1%D8%AF%D8%A9today.png" width="150" alt="شاشة النهاردة" />
      <br /><sub><b>النهاردة</b></sub>
    </td>
    <td align="center" width="25%">
      <img src="assets/screenShots/journal%D8%A7%D9%84%D9%88%D9%85%D9%8A%D8%A7%D8%AA.png" width="150" alt="شاشة اليوميات" />
      <br /><sub><b>اليوميات</b></sub>
    </td>
    <td align="center" width="25%">
      <img src="assets/screenShots/%D8%A7%D9%84%D8%A7%D8%AD%D8%B5%D8%A7%D8%A6%D9%8A%D8%A7%D8%AAstats.png" width="150" alt="شاشة الإحصائيات" />
      <br /><sub><b>الإحصائيات</b></sub>
    </td>
    <td align="center" width="25%">
      <img src="assets/screenShots/hitmap%D8%A7%D9%84%D8%AE%D8%B1%D9%8A%D8%B7%D8%A9%20%D8%A7%D9%84%D8%AD%D8%B1%D8%A7%D8%B1%D9%8A%D8%A9.png" width="150" alt="الخريطة الحرارية" />
      <br /><sub><b>الخريطة الحرارية</b></sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="25%">
      <img src="assets/screenShots/%D8%AD%D8%A7%D8%B3%D8%B3%20%D8%A7%D9%8A%D9%87%20%D8%A7%D9%84%D9%86%D9%87%D8%A7%D8%B1%D8%AF%D8%A9.png" width="150" alt="تسجيل المزاج" />
      <br /><sub><b>تسجيل المزاج</b></sub>
    </td>
    <td align="center" width="25%">
      <img src="assets/screenShots/addHabit1.png" width="150" alt="إضافة عادة - الخطوة الأولى" />
      <br /><sub><b>إضافة عادة · الخطوة ١</b></sub>
    </td>
    <td align="center" width="25%">
      <img src="assets/screenShots/addHabit2.png" width="150" alt="إضافة عادة - الخطوة الثانية" />
      <br /><sub><b>إضافة عادة · الخطوة ٢</b></sub>
    </td>
    <td align="center" width="25%">
      <img src="assets/screenShots/addHabit3.png" width="150" alt="إضافة عادة - الخطوة الثالثة" />
      <br /><sub><b>إضافة عادة · الخطوة ٣</b></sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="25%">
      <img src="assets/screenShots/settings.png" width="150" alt="شاشة الإعدادات" />
      <br /><sub><b>الإعدادات</b></sub>
    </td>
    <td align="center" width="25%">
      <img src="assets/screenShots/theme.png" width="150" alt="إعدادات المظهر" />
      <br /><sub><b>المظهر</b></sub>
    </td>
    <td align="center" width="25%">
      <img src="assets/screenShots/language.png" width="150" alt="إعدادات اللغة" />
      <br /><sub><b>اللغة</b></sub>
    </td>
    <td width="25%"></td>
  </tr>
</table>

---

## المزايا

| القسم | أبرز المزايا |
|:---:|---|
| **🏠 النهاردة** | التاريخ والتحية، وبطاقة التقدم اليومي بحلقة نسبة وعدّاد «منجز من الإجمالي»، وقائمة العادات المجدولة في اليوم فقط. اضغط الدائرة لتسجيل الإنجاز، أو اضغط الصف لفتح التفاصيل. توجد حالة فارغة أنيقة مع زر «إضافة عادة»، وبطاقة «حاسس ايه النهارده؟» لفتح تسجيل المزاج. |
| **✅ العادات** | إضافة عادة عبر 3 خطوات: الاسم (إلزامي)، أيقونة من 12 أيقونة، لون من 6 ألوان، ثم التكرار (كل يوم أو أيام محددة مع اختيار يوم واحد على الأقل)، ثم تاريخ البداية. شاشة التفاصيل تعرض السلسلة الحالية، آخر 7 أيام، تقويم الشهر الحالي ونسبة الإنجاز الشهرية، والملاحظات (إضافة/تعديل)، مع تعديل الاسم والتكرار وتاريخ البداية وحذف العادة بعد تأكيد. |
| **📝 اليوميات والمزاج** | تسجيل المزاج اليومي من 5 حالات (😄 🙂 😐 😕 😞) مع ملاحظة اختيارية. توجد يومية واحدة لكل يوم، وإعادة التسجيل في نفس اليوم تُحدِّث المزاج والملاحظة. تُعرض الإدخالات من الأحدث إلى الأقدم مع وقت التسجيل، مع حالة فارغة تدعو لأول تسجيل. |
| **📊 الإحصائيات** | نسبة الإنجاز خلال آخر 7 أيام، وأعمدة لعدد العادات المنجزة لكل يوم في آخر 7 أيام، وبطاقتان لأفضل سلسلة حالية وإجمالي مرات الإنجاز. تظهر حالة فارغة إذا لم توجد أي تسجيلات بعد. |
| **🗓️ الخريطة الحرارية** | شاشة مستقلة تُفتح من الإحصائيات: شبكة 5 أسابيع (35 يومًا) بأربع درجات لونية حسب عدد العادات المنجزة يوميًا، مع نطاق التاريخ، وأيام الأسبوع، ومفتاح ألوان من الأقل إلى الأكثر. |
| **🎨 الإعدادات والمظهر** | اختيار المظهر (النظام / فاتح / داكن) ويُطبَّق فورًا ويُحفظ بين مرات التشغيل، واختيار اللغة، وبطاقة توضّح أن بياناتك محفوظة على هذا الجهاز. |
| **🌍 اللغة والتعريب** | واجهة عربية (RTL) وإنجليزية (LTR) ولغة النظام، مع 137 مفتاح ترجمة لكل لغة عبر ARB وgen-l10n. عند اختيار العربية تنقلب الواجهة إلى RTL وتبقى الرسوم والأرقام بترتيب LTR. |
| **📴 دون اتصال** | لا يحتاج التطبيق إنترنتًا ولا حسابًا: العادات وسجلاتها واليوميات والإعدادات تُخزَّن محليًا عبر Hive CE، ولا تُرسل إلى أي خادم. |

---

## التقنيات

| التقنية | الإصدار | دورها في التطبيق |
|:---:|:---:|---|
| **Flutter** | `3.47.5` | إطار العمل والواجهات |
| **Dart** | `3.13.4` | لغة التطوير |
| **Provider** | `6.1.6` | إدارة الحالة عبر `ChangeNotifier` والـ ViewModels |
| **go_router** | `18.2.1` | التنقل والمسارات المتداخلة وتبويبات مستقلة الحالة |
| **hive_ce / hive_ce_flutter** | `2.25.0` / `2.6.2` | تخزين محلي دائم وسريع دون إنترنت |
| **flutter_localizations + intl** | SDK + `0.20.3` | التعريب وتنسيق التواريخ والأرقام |
| **flutter_native_splash** | `2.4.8` (dev) | توليد شاشة البداية الأصلية |
| **flutter_launcher_icons** | `0.14.4` (dev) | توليد أيقونات التطبيق |
| **flutter_lints** | `6.0.0` (dev) | قواعد فحص وجودة الكود |

---

## بنية المشروع

يعتمد المشروع على تنظيم **Feature-first**؛ كل ميزة في مجلد مستقل، وداخلها فصل بين `domain` (النماذج والحسابات النقية)، و`data` (المستودعات فوق Hive)، و`presentation` (الشاشات والـ ViewModels). الثيم والمسارات والتخزين والترجمة مشتركة داخل `core`. الحقن يتم عبر `Provider` في `main.dart`، والتنقل عبر `go_router` بتبويبات مستقلة الحالة (`StatefulShellRoute.indexedStack`).

<div dir="ltr">

```text
lib/
├── main.dart                  # تهيئة التطبيق والحقن عبر Provider
├── core/
│   ├── l10n/                  # app_en.arb و app_ar.arb + الملفات المولّدة
│   ├── router/                # AppRouter و AppShell (التبويبات الأربعة)
│   ├── storage/               # AppStorage: تهيئة Hive وفتح الصناديق
│   ├── theme/                 # الألوان والثيم والمسافات والحواف والخطوط
│   └── utils/                 # date_key: مفاتيح الأيام YYYY-MM-DD
└── features/
    ├── today/                 # شاشة النهاردة + TodayViewModel
    ├── habits/                # العادات: domain/data + إضافة/تعديل/تفاصيل
    ├── mood/                  # شيت تسجيل المزاج
    ├── journal/               # اليوميات: model/repo/VM/الشاشة
    ├── stats/                 # الحسابات + الإحصائيات + الخريطة الحرارية
    ├── setting/               # الإعدادات: المظهر واللغة
    └── dev/                   # شاشة تطوير مساعدة (غير مربوطة بالمسارات)
```

</div>

### المسارات

| المسار | الشاشة |
|:---:|---|
| `/today` | النهاردة (التبويب الرئيسي) |
| `/today/add` | إضافة عادة |
| `/today/habit/:id` | تفاصيل العادة |
| `/today/habit/:id/edit` | تعديل العادة |
| `/journal` | اليوميات |
| `/stats` | الإحصائيات |
| `/stats/heatmap` | الخريطة الحرارية |
| `/settings` | الإعدادات |
| `/settings/appearance` | المظهر |
| `/settings/language` | اللغة |

---

## البيانات والحسابات

### التخزين المحلي

يُهيّئ `AppStorage.init()` مكتبة Hive عبر `Hive.initFlutter()` ويفتح أربعة صناديق من نوع `Box<String>` قبل تشغيل الواجهة. تُخزَّن القيم كنصوص JSON، وتبقى محفوظة بين مرات التشغيل:

| الصندوق | المفتاح | المحتوى |
|:---:|:---:|---|
| `habits` | معرّف العادة | الاسم، الأيقونة، لون العادة، أيام التكرار، تاريخ البداية، الملاحظات |
| `habit_logs` | `YYYY-MM-DD` | قائمة معرّفات العادات المكتملة في ذلك اليوم |
| `journal` | `YYYY-MM-DD` | مزاج اليوم، الملاحظة الاختيارية، ووقت الإنشاء (يومية واحدة لكل يوم) |
| `settings` | `app_settings` | وضع المظهر واللغة المختارة |

الإعدادات الافتراضية عند أول تشغيل هي مظهر النظام واللغة العربية. عند حذف عادة تُحذف من `habits` وتُنظَّف معرّفاتها من سجلات `habit_logs` في كل الأيام.

### كيف تُحسب الإحصائيات؟

- **التقدم اليومي:** عدد العادات المجدولة والمكتملة اليوم ÷ إجمالي العادات المجدولة اليوم.
- **نسبة آخر 7 أيام:** مجموع مرات الإنجاز خلال آخر 7 أيام ÷ عدد مرات جدولة العادات في تلك الأيام، مُقرَّبة لأقرب عدد صحيح وبحد أقصى 100%، وتكون 0 إذا لم توجد عادات مجدولة.
- **السلسلة الحالية للعادة:** عدد الأيام المجدولة المكتملة المتتالية بالرجوع من اليوم، مع تجاهل الأيام غير المجدولة والتوقف عند تاريخ بداية العادة. عدم إكمال اليوم الحالي لا يكسر السلسلة لأن اليوم لم ينتهِ بعد.
- **نسبة الشهر في التفاصيل:** الأيام المجدولة المكتملة من بداية الشهر حتى اليوم ÷ الأيام المجدولة في نفس الفترة.
- **أفضل سلسلة في الإحصائيات:** أعلى «سلسلة حالية» بين كل العادات.
- **إجمالي التسجيلات:** مجموع مرات إتمام العادات على كل الأيام المخزنة.
- **الخريطة الحرارية:** تُقسَّم الأيام إلى 4 مستويات لونية (0–3) بناءً على عدد الإنجازات في اليوم مقارنةً بأعلى يوم في الفترة.

---

## التشغيل المحلي

### المتطلبات

- **Flutter 3.47.5** (Dart 3.13.4) أو إصدار متوافق مع قيد `sdk: ^3.13.4`.
- **Android SDK** ومحاكي أو جهاز Android 7.0 (API 24) فأحدث.
- **Xcode** على macOS عند الرغبة في بناء iOS.
- **Chrome** لتشغيل نسخة الويب.

### الخطوات

<div dir="ltr">

```bash
git clone https://github.com/MohamedElsay0d/Routine-App.git
cd Routine-App
flutter pub get
flutter run
```

</div>

### أوامر مفيدة

- `flutter analyze` للتحقق الساكن من الكود.
- `flutter gen-l10n` بعد تعديل ملفات `lib/core/l10n/app_en.arb` أو `app_ar.arb` (ويمكن توليدها تلقائيًا مع `flutter pub get`).
- لتوليد ملفات شاشة البداية والأيقونات بعد تعديلها، راجع [الهوية البصرية وشاشة البداية](#الهوية-البصرية-وشاشة-البداية).

---

## بناء الإصدار

<div dir="ltr">

```bash
flutter build apk --release
flutter build appbundle --release
flutter build apk --release --split-per-abi
flutter build web --release
```

</div>

| الناتج | المسار |
|:---:|---|
| Android APK | `build/app/outputs/flutter-apk/app-release.apk` |
| Android App Bundle | `build/app/outputs/bundle/release/app-release.aab` |
| APKs مقسّمة حسب المعمارية | `build/app/outputs/flutter-apk/` |
| Web | `build/web/` |

- لبناء iOS على macOS: `flutter build ipa --release` عبر Xcode.
- ملفات البناء تُنشأ داخل مجلد `build/` غير المتتبَع في Git.
- لا يحتاج التطبيق إلى مفاتيح API أو خدمات خارجية أثناء التشغيل.

---

## الهوية البصرية وشاشة البداية

### الهوية والثيم

- **الشعار:** `assets/Routine_mark.png` — مربع أخضر بحواف دائرية بداخله ورقة بيضاء بعروق خضراء ونقطة شمس خوخية.
- **الثيم:** Material 3 مخصص مبني على رموز تصميم في `lib/core/theme/`، ويعمل في الوضعين الفاتح والداكن:
  - الفاتح: أخضر أساسي `#2E7D64`، خوخي ثانوي `#F2A65A`، خلفية `#F7F9F8`، سطوح `#FFFFFF`.
  - الداكن: أخضر أساسي `#7FD1B9`، خوخي ثانوي `#FFC58A`، خلفية `#0F1513`، سطوح `#1A211E`.
  - 6 ألوان باستيل مميزة للعادات تُدار عبر `AppPalette` كامتداد للثيم (`ThemeExtension`).

### أيقونة التطبيق

تُولَّد أيقونات Android وiOS من `assets/Routine_mark.png` عبر `flutter_launcher_icons` (الإعداد في `pubspec.yaml`). لإعادة التوليد:

<div dir="ltr">

```bash
dart run flutter_launcher_icons
```

</div>

### شاشة البداية

تُولَّد شاشة البداية الأصلية عبر `flutter_native_splash` لمنصات Android وiOS والويب من الإعداد الموجود في `flutter_native_splash.yaml`، والأصول محفوظة في `assets/splash/`:

- خلفية فاتحة `#F7F9F8` وداكنة `#0F1513`.
- الشعار في المنتصف، وكلمة **Routine** في الأسفل (`branding` بمسافة سفلية 40)، مع `fullscreen: false`.
- صور وأبعاد مخصصة لـ Android 12+ (الشعار داخل الدائرة الآمنة وbranding منفصل).
- بعد شاشة البداية يفتح التطبيق مباشرة على تبويب النهاردة.

لإعادة توليد ملفات الشاشة بعد تعديل الإعداد أو الأصول:

<div dir="ltr">

```bash
dart run flutter_native_splash:create
```

</div>

---

## التواصل

- GitHub: [@MohamedElsay0d](https://github.com/MohamedElsay0d)
- المستودع: [Routine-App](https://github.com/MohamedElsay0d/Routine-App)
- الإبلاغ عن مشكلة: [Issues](https://github.com/MohamedElsay0d/Routine-App/issues)

---

<p align="center">
  <sub>صُنع بـ ❤️ باستخدام Flutter</sub><br /><br />
  <strong>إذا أعجبك المشروع، لا تنسَ وضع ⭐ على المستودع.</strong>
</p>

</div>
