import '../models/calendar_locale_data.dart';

/// Built-in locales and a lightweight registry for custom locales.
///
/// Ships with zero external dependencies and includes:
/// - `'en'` — English
/// - `'si'` — Sinhala (සිංහල)
/// - `'ta'` — Tamil (தமிழ்)
/// - `'ar'` — Arabic (العربية, RTL + Arabic-Indic digits)
/// - `'hi'` — Hindi (हिन्दी, Devanagari digits)
/// - `'ur'` — Urdu (اردو, RTL + Urdu digits)
/// - `'fa'` — Persian (فارسی, RTL + Persian digits)
/// - `'bn'` — Bengali (বাংলা, Bengali digits)
/// - `'es'` — Spanish (Español)
/// - `'fr'` — French (Français)
/// - `'ja'` — Japanese (日本語)
class CalendarLocales {
  CalendarLocales._();

  /// English (`en`) locale data.
  static const CalendarLocaleData en = CalendarLocaleData(
    localeCode: 'en',
    displayName: 'English',
    monthNames: [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ],
    shortMonthNames: [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ],
    weekdayNames: [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ],
    shortWeekdayNames: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
    isRtl: false,
    defaultFirstDayOfWeek: DateTime.monday,
    todayLabel: 'Today',
    previousMonthTooltip: 'Previous month',
    nextMonthTooltip: 'Next month',
  );

  /// Sinhala (`si`) locale data.
  static const CalendarLocaleData si = CalendarLocaleData(
    localeCode: 'si',
    displayName: 'සිංහල',
    monthNames: [
      'ජනවාරි',
      'පෙබරවාරි',
      'මාර්තු',
      'අප්‍රේල්',
      'මැයි',
      'ජූනි',
      'ජූලි',
      'අගෝස්තු',
      'සැප්තැම්බර්',
      'ඔක්තෝබර්',
      'නොවැම්බර්',
      'දෙසැම්බර්',
    ],
    shortMonthNames: [
      'ජන',
      'පෙබ',
      'මාර්',
      'අප්‍රේ',
      'මැයි',
      'ජූනි',
      'ජූලි',
      'අගෝ',
      'සැප්',
      'ඔක්',
      'නොවැ',
      'දෙසැ',
    ],
    weekdayNames: [
      'සඳුදා',
      'අඟහරුවාදා',
      'බදාදා',
      'බ්‍රහස්පතින්දා',
      'සිකුරාදා',
      'සෙනසුරාදා',
      'ඉරිදා',
    ],
    shortWeekdayNames: ['සඳු', 'අඟ', 'බදා', 'බ්‍රහ', 'සිකු', 'සෙන', 'ඉරි'],
    isRtl: false,
    defaultFirstDayOfWeek: DateTime.monday,
    todayLabel: 'අද',
    previousMonthTooltip: 'පෙර මාසය',
    nextMonthTooltip: 'ඊළඟ මාසය',
  );

  /// Tamil (`ta`) locale data.
  static const CalendarLocaleData ta = CalendarLocaleData(
    localeCode: 'ta',
    displayName: 'தமிழ்',
    monthNames: [
      'ஜனவரி',
      'பிப்ரவரி',
      'மார்ச்',
      'ஏப்ரல்',
      'மே',
      'ஜூன்',
      'ஜூலை',
      'ஆகஸ்ட்',
      'செப்டம்பர்',
      'அக்டோபர்',
      'நவம்பர்',
      'டிசம்பர்',
    ],
    shortMonthNames: [
      'ஜன',
      'பிப்',
      'மார்',
      'ஏப்',
      'மே',
      'ஜூன்',
      'ஜூலை',
      'ஆக',
      'செப்',
      'அக்',
      'நவ',
      'டிச',
    ],
    weekdayNames: [
      'திங்கள்',
      'செவ்வாய்',
      'புதன்',
      'வியாழன்',
      'வெள்ளி',
      'சனி',
      'ஞாயிறு',
    ],
    shortWeekdayNames: ['திங்', 'செவ்', 'புத', 'வியா', 'வெள்', 'சனி', 'ஞாயி'],
    isRtl: false,
    defaultFirstDayOfWeek: DateTime.monday,
    todayLabel: 'இன்று',
    previousMonthTooltip: 'முந்தைய மாதம்',
    nextMonthTooltip: 'அடுத்த மாதம்',
  );

  /// Arabic (`ar`) locale data with RTL layout and Arabic-Indic digits.
  static const CalendarLocaleData ar = CalendarLocaleData(
    localeCode: 'ar',
    displayName: 'العربية',
    monthNames: [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ],
    shortMonthNames: [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ],
    weekdayNames: [
      'الإثنين',
      'الثلاثاء',
      'الأربعاء',
      'الخميس',
      'الجمعة',
      'السبت',
      'الأحد',
    ],
    shortWeekdayNames: ['إثن', 'ثلا', 'أرب', 'خمي', 'جمع', 'سبت', 'أحد'],
    isRtl: true,
    defaultFirstDayOfWeek: DateTime.saturday,
    digits: ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'],
    todayLabel: 'اليوم',
    previousMonthTooltip: 'الشهر السابق',
    nextMonthTooltip: 'الشهر التالي',
  );

  /// Hindi (`hi`) locale data with Devanagari digits.
  static const CalendarLocaleData hi = CalendarLocaleData(
    localeCode: 'hi',
    displayName: 'हिन्दी',
    monthNames: [
      'जनवरी',
      'फ़रवरी',
      'मार्च',
      'अप्रैल',
      'मई',
      'जून',
      'जुलाई',
      'अगस्त',
      'सितंबर',
      'अक्टूबर',
      'नवंबर',
      'दिसंबर',
    ],
    shortMonthNames: [
      'जन',
      'फ़र',
      'मार्च',
      'अप्रै',
      'मई',
      'जून',
      'जुला',
      'अग',
      'सित',
      'अक्टू',
      'नवं',
      'दिस',
    ],
    weekdayNames: [
      'सोमवार',
      'मंगलवार',
      'बुधवार',
      'गुरुवार',
      'शुक्रवार',
      'शनिवार',
      'रविवार',
    ],
    shortWeekdayNames: ['सोम', 'मंगल', 'बुध', 'गुरु', 'शुक्र', 'शनि', 'रवि'],
    isRtl: false,
    defaultFirstDayOfWeek: DateTime.sunday,
    digits: ['०', '१', '२', '३', '४', '५', '६', '७', '८', '९'],
    todayLabel: 'आज',
    previousMonthTooltip: 'पिछला महीना',
    nextMonthTooltip: 'अगला महीना',
  );

  /// Urdu (`ur`) locale data with RTL layout and Urdu digits.
  static const CalendarLocaleData ur = CalendarLocaleData(
    localeCode: 'ur',
    displayName: 'اردو',
    monthNames: [
      'جنوری',
      'فروری',
      'مارچ',
      'اپریل',
      'مئی',
      'جون',
      'جولائی',
      'اگست',
      'ستمبر',
      'اکتوبر',
      'نومبر',
      'دسمبر',
    ],
    shortMonthNames: [
      'جنوری',
      'فروری',
      'مارچ',
      'اپریل',
      'مئی',
      'جون',
      'جولائی',
      'اگست',
      'ستمبر',
      'اکتوبر',
      'نومبر',
      'دسمبر',
    ],
    weekdayNames: [
      'پیر',
      'منگل',
      'بدھ',
      'جمعرات',
      'جمعہ',
      'ہفتہ',
      'اتوار',
    ],
    shortWeekdayNames: [
      'پیر',
      'منگل',
      'بدھ',
      'جمعرات',
      'جمعہ',
      'ہفتہ',
      'اتوار'
    ],
    isRtl: true,
    defaultFirstDayOfWeek: DateTime.monday,
    digits: ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'],
    todayLabel: 'آج',
    previousMonthTooltip: 'پچھلا مہینہ',
    nextMonthTooltip: 'اگلا مہینہ',
  );

  /// Persian (`fa`) locale data with RTL layout and Persian digits.
  static const CalendarLocaleData fa = CalendarLocaleData(
    localeCode: 'fa',
    displayName: 'فارسی',
    monthNames: [
      'ژانویه',
      'فوریه',
      'مارس',
      'آوریل',
      'مه',
      'ژوئن',
      'ژوئیه',
      'اوت',
      'سپتامبر',
      'اکتبر',
      'نوامبر',
      'دسامبر',
    ],
    shortMonthNames: [
      'ژان',
      'فور',
      'مار',
      'آور',
      'مه',
      'ژوئن',
      'ژوئ',
      'اوت',
      'سپت',
      'اکت',
      'نوا',
      'دسا',
    ],
    weekdayNames: [
      'دوشنبه',
      'سه‌شنبه',
      'چهارشنبه',
      'پنجشنبه',
      'جمعه',
      'شنبه',
      'یکشنبه',
    ],
    shortWeekdayNames: ['د', 'س', 'چ', 'پ', 'ج', 'ش', 'ی'],
    isRtl: true,
    defaultFirstDayOfWeek: DateTime.saturday,
    digits: ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'],
    todayLabel: 'امروز',
    previousMonthTooltip: 'ماه قبل',
    nextMonthTooltip: 'ماه بعد',
  );

  /// Bengali (`bn`) locale data with Bengali digits.
  static const CalendarLocaleData bn = CalendarLocaleData(
    localeCode: 'bn',
    displayName: 'বাংলা',
    monthNames: [
      'জানুয়ারি',
      'ফেব্রুয়ারি',
      'মার্চ',
      'এপ্রিল',
      'মে',
      'জুন',
      'জুলাই',
      'আগস্ট',
      'সেপ্টেম্বর',
      'অক্টোবর',
      'নভেম্বর',
      'ডিসেম্বর',
    ],
    shortMonthNames: [
      'জানু',
      'ফেব্রু',
      'মার্চ',
      'এপ্রি',
      'মে',
      'জুন',
      'জুলাই',
      'আগ',
      'সেপ্টে',
      'অক্টো',
      'নভে',
      'ডিসে',
    ],
    weekdayNames: [
      'সোমবার',
      'মঙ্গলবার',
      'বুধবার',
      'বৃহস্পতিবার',
      'শুক্রবার',
      'শনিবার',
      'রবিবার',
    ],
    shortWeekdayNames: ['সোম', 'মঙ্গল', 'বুধ', 'বৃহ', 'শুক্র', 'শনি', 'রবি'],
    isRtl: false,
    defaultFirstDayOfWeek: DateTime.sunday,
    digits: ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'],
    todayLabel: 'আজ',
    previousMonthTooltip: 'পূর্ববর্তী মাস',
    nextMonthTooltip: 'পরবর্তী মাস',
  );

  /// Spanish (`es`) locale data.
  static const CalendarLocaleData es = CalendarLocaleData(
    localeCode: 'es',
    displayName: 'Español',
    monthNames: [
      'Enero',
      'Febrero',
      'Marzo',
      'Abril',
      'Mayo',
      'Junio',
      'Julio',
      'Agosto',
      'Septiembre',
      'Octubre',
      'Noviembre',
      'Diciembre',
    ],
    shortMonthNames: [
      'Ene',
      'Feb',
      'Mar',
      'Abr',
      'May',
      'Jun',
      'Jul',
      'Ago',
      'Sep',
      'Oct',
      'Nov',
      'Dic',
    ],
    weekdayNames: [
      'Lunes',
      'Martes',
      'Miércoles',
      'Jueves',
      'Viernes',
      'Sábado',
      'Domingo',
    ],
    shortWeekdayNames: ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'],
    isRtl: false,
    defaultFirstDayOfWeek: DateTime.monday,
    todayLabel: 'Hoy',
    previousMonthTooltip: 'Mes anterior',
    nextMonthTooltip: 'Mes siguiente',
  );

  /// French (`fr`) locale data.
  static const CalendarLocaleData fr = CalendarLocaleData(
    localeCode: 'fr',
    displayName: 'Français',
    monthNames: [
      'Janvier',
      'Février',
      'Mars',
      'Avril',
      'Mai',
      'Juin',
      'Juillet',
      'Août',
      'Septembre',
      'Octobre',
      'Novembre',
      'Décembre',
    ],
    shortMonthNames: [
      'Janv',
      'Févr',
      'Mars',
      'Avr',
      'Mai',
      'Juin',
      'Juil',
      'Août',
      'Sept',
      'Oct',
      'Nov',
      'Déc',
    ],
    weekdayNames: [
      'Lundi',
      'Mardi',
      'Mercredi',
      'Jeudi',
      'Vendredi',
      'Samedi',
      'Dimanche',
    ],
    shortWeekdayNames: ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'],
    isRtl: false,
    defaultFirstDayOfWeek: DateTime.monday,
    todayLabel: "Aujourd'hui",
    previousMonthTooltip: 'Mois précédent',
    nextMonthTooltip: 'Mois suivant',
  );

  /// Japanese (`ja`) locale data.
  static const CalendarLocaleData ja = CalendarLocaleData(
    localeCode: 'ja',
    displayName: '日本語',
    monthNames: [
      '1月',
      '2月',
      '3月',
      '4月',
      '5月',
      '6月',
      '7月',
      '8月',
      '9月',
      '10月',
      '11月',
      '12月',
    ],
    shortMonthNames: [
      '1月',
      '2月',
      '3月',
      '4月',
      '5月',
      '6月',
      '7月',
      '8月',
      '9月',
      '10月',
      '11月',
      '12月',
    ],
    weekdayNames: [
      '月曜日',
      '火曜日',
      '水曜日',
      '木曜日',
      '金曜日',
      '土曜日',
      '日曜日',
    ],
    shortWeekdayNames: ['月', '火', '水', '木', '金', '土', '日'],
    isRtl: false,
    defaultFirstDayOfWeek: DateTime.sunday,
    todayLabel: '今日',
    previousMonthTooltip: '前月',
    nextMonthTooltip: '翌月',
  );

  static const Map<String, CalendarLocaleData> _builtIn = {
    'en': en,
    'si': si,
    'ta': ta,
    'ar': ar,
    'hi': hi,
    'ur': ur,
    'fa': fa,
    'bn': bn,
    'es': es,
    'fr': fr,
    'ja': ja,
  };

  static final Map<String, CalendarLocaleData> _custom = {};

  /// Normalizes a locale tag such as `'si-LK'` or `'SI_lk'` into lowercase
  /// underscore form (`'si_lk'`).
  static String _normalizeCode(String code) {
    return code.trim().replaceAll('-', '_').toLowerCase();
  }

  /// Registers or overrides a locale in the global registry.
  ///
  /// Example:
  /// ```dart
  /// CalendarLocales.register('fr', myFrenchLocaleData);
  /// ```
  static void register(String localeCode, CalendarLocaleData data) {
    _custom[_normalizeCode(localeCode)] = data;
  }

  /// Removes a previously registered custom locale.
  static void unregister(String localeCode) {
    _custom.remove(_normalizeCode(localeCode));
  }

  /// Clears all custom registered locales.
  static void clearCustomLocales() {
    _custom.clear();
  }

  /// Returns all currently available locale codes (built-in and custom).
  static List<String> get supportedLocaleCodes =>
      {..._builtIn.keys, ..._custom.keys}.toList(growable: false);

  /// Resolves a locale string like `'si_LK'`, `'ar-AE'`, `'ta'`, or `'en_US'`
  /// to a [CalendarLocaleData].
  ///
  /// Resolution order:
  /// 1. Exact match in custom registry
  /// 2. Exact match in built-in locales
  /// 3. Language-only prefix (e.g. `'si'` from `'si_LK'`) in custom registry
  /// 4. Language-only prefix in built-in locales
  /// 5. Fallback to [CalendarLocales.en]
  static CalendarLocaleData resolve(String localeCode) {
    final normalized = _normalizeCode(localeCode);
    if (normalized.isEmpty) return en;

    if (_custom.containsKey(normalized)) return _custom[normalized]!;
    if (_builtIn.containsKey(normalized)) return _builtIn[normalized]!;

    final languageCode = normalized.split('_').first;
    if (_custom.containsKey(languageCode)) return _custom[languageCode]!;
    if (_builtIn.containsKey(languageCode)) return _builtIn[languageCode]!;

    return en;
  }
}
