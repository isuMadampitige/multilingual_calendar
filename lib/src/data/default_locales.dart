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

  /// Territory (ISO 3166-1 alpha-2, lowercase) to CLDR first day of week.
  ///
  /// Used by [resolve] when a locale tag includes a region subtag (e.g.
  /// `'en_US'` -> Sunday, `'en_GB'` -> Monday, `'ar_SA'` -> Sunday,
  /// `'ar_AE'` -> Saturday) without duplicating full locale tables.
  static const Map<String, int> _territoryFirstDayOfWeek = {
    // Sunday-start territories
    'ar': DateTime.sunday,
    'bd': DateTime.sunday,
    'br': DateTime.sunday,
    'bw': DateTime.sunday,
    'ca': DateTime.sunday,
    'cn': DateTime.sunday,
    'co': DateTime.sunday,
    'do': DateTime.sunday,
    'et': DateTime.sunday,
    'gt': DateTime.sunday,
    'hk': DateTime.sunday,
    'hn': DateTime.sunday,
    'id': DateTime.sunday,
    'il': DateTime.sunday,
    'in': DateTime.sunday,
    'jm': DateTime.sunday,
    'jp': DateTime.sunday,
    'ke': DateTime.sunday,
    'kh': DateTime.sunday,
    'kr': DateTime.sunday,
    'la': DateTime.sunday,
    'mm': DateTime.sunday,
    'mo': DateTime.sunday,
    'mt': DateTime.sunday,
    'mx': DateTime.sunday,
    'ni': DateTime.sunday,
    'np': DateTime.sunday,
    'pa': DateTime.sunday,
    'pe': DateTime.sunday,
    'ph': DateTime.sunday,
    'pk': DateTime.sunday,
    'pr': DateTime.sunday,
    'pt': DateTime.sunday,
    'py': DateTime.sunday,
    'sa': DateTime.sunday,
    'sg': DateTime.sunday,
    'sv': DateTime.sunday,
    'th': DateTime.sunday,
    'tt': DateTime.sunday,
    'tw': DateTime.sunday,
    'us': DateTime.sunday,
    've': DateTime.sunday,
    'ye': DateTime.sunday,
    'za': DateTime.sunday,
    'zw': DateTime.sunday,
    // Saturday-start territories
    'ae': DateTime.saturday,
    'af': DateTime.saturday,
    'bh': DateTime.saturday,
    'dj': DateTime.saturday,
    'dz': DateTime.saturday,
    'eg': DateTime.saturday,
    'iq': DateTime.saturday,
    'ir': DateTime.saturday,
    'jo': DateTime.saturday,
    'kw': DateTime.saturday,
    'ly': DateTime.saturday,
    'om': DateTime.saturday,
    'qa': DateTime.saturday,
    'sd': DateTime.saturday,
    'sy': DateTime.saturday,
    // Monday-start territories
    'at': DateTime.monday,
    'au': DateTime.monday,
    'be': DateTime.monday,
    'bg': DateTime.monday,
    'by': DateTime.monday,
    'ch': DateTime.monday,
    'cl': DateTime.monday,
    'cr': DateTime.monday,
    'cz': DateTime.monday,
    'de': DateTime.monday,
    'dk': DateTime.monday,
    'ec': DateTime.monday,
    'ee': DateTime.monday,
    'es': DateTime.monday,
    'fi': DateTime.monday,
    'fr': DateTime.monday,
    'gb': DateTime.monday,
    'gh': DateTime.monday,
    'gr': DateTime.monday,
    'hr': DateTime.monday,
    'hu': DateTime.monday,
    'ie': DateTime.monday,
    'is': DateTime.monday,
    'it': DateTime.monday,
    'lb': DateTime.monday,
    'lk': DateTime.monday,
    'lt': DateTime.monday,
    'lv': DateTime.monday,
    'ma': DateTime.monday,
    'my': DateTime.monday,
    'ng': DateTime.monday,
    'nl': DateTime.monday,
    'no': DateTime.monday,
    'nz': DateTime.monday,
    'pl': DateTime.monday,
    'ro': DateTime.monday,
    'rs': DateTime.monday,
    'ru': DateTime.monday,
    'se': DateTime.monday,
    'si': DateTime.monday,
    'sk': DateTime.monday,
    'tn': DateTime.monday,
    'tr': DateTime.monday,
    'ua': DateTime.monday,
    'uy': DateTime.monday,
    'vn': DateTime.monday,
  };

  /// Normalizes a locale tag such as `'si-LK'` or `'SI_lk'` into lowercase
  /// underscore form (`'si_lk'`).
  static String _normalizeCode(String code) {
    return code.trim().replaceAll('-', '_').toLowerCase();
  }

  /// Extracts a 2-letter territory subtag (e.g. `'us'` from `'en_us'` or
  /// `'cn'` from `'zh_hans_cn'`), or `null` if none is present.
  static String? _extractTerritory(String normalized) {
    final parts = normalized.split('_');
    for (var i = 1; i < parts.length; i++) {
      final part = parts[i];
      if (part.length == 2 && _isAsciiLetters(part)) {
        return part;
      }
    }
    return null;
  }

  static bool _isAsciiLetters(String value) {
    for (var i = 0; i < value.length; i++) {
      final code = value.codeUnitAt(i);
      if (code < 97 || code > 122) return false;
    }
    return value.isNotEmpty;
  }

  /// Returns the default first day of the week (`DateTime.monday`..`DateTime.sunday`)
  /// for a 2-letter ISO 3166-1 territory code such as `'US'`, `'GB'`, or `'AE'`,
  /// or `null` if the territory is not in the built-in table.
  static int? firstDayOfWeekForTerritory(String territoryCode) {
    return _territoryFirstDayOfWeek[territoryCode.trim().toLowerCase()];
  }

  /// Registers or overrides a locale in the global registry.
  ///
  /// Example:
  /// ```dart
  /// CalendarLocales.register('de', CalendarExtraLocales.de);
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
  /// 1. Exact match in custom registry (returned as-is, preserving custom week start)
  /// 2. Exact match in built-in locales
  /// 3. Language-only prefix (e.g. `'en'` from `'en_US'`) in custom registry
  /// 4. Language-only prefix in built-in locales
  /// 5. Fallback to [CalendarLocales.en]
  ///
  /// When resolved via steps 3–5 and [localeCode] includes a recognized region
  /// subtag (such as `'en_US'` or `'fr_CA'`), [CalendarLocaleData.defaultFirstDayOfWeek]
  /// is automatically adjusted to match that territory's week start.
  static CalendarLocaleData resolve(String localeCode) {
    final normalized = _normalizeCode(localeCode);
    if (normalized.isEmpty) return en;

    if (_custom.containsKey(normalized)) return _custom[normalized]!;
    if (_builtIn.containsKey(normalized)) return _builtIn[normalized]!;

    final languageCode = normalized.split('_').first;
    final CalendarLocaleData base =
        _custom[languageCode] ?? _builtIn[languageCode] ?? en;

    final territory = _extractTerritory(normalized);
    if (territory != null) {
      final territoryFirstDay = _territoryFirstDayOfWeek[territory];
      if (territoryFirstDay != null &&
          territoryFirstDay != base.defaultFirstDayOfWeek) {
        return base.copyWith(defaultFirstDayOfWeek: territoryFirstDay);
      }
    }

    return base;
  }
}
