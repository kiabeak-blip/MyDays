import 'package:intl/intl.dart';
import '../providers/calendar_provider.dart';

/// Date-label formatting that honours the user's chosen calendar.
///
/// Gregorian delegates to [DateFormat] (unchanged behaviour). Ethiopian
/// converts the day and composes the label from Ethiopian month names, while
/// keeping the weekday from intl — the weekday is the same real day in both
/// calendars, and the `am` locale already yields Amharic weekday names.

class EthiopianDate {
  final int year, month, day;
  const EthiopianDate(this.year, this.month, this.day);
}

const _etMonthsGeez = [
  'መስከረም', 'ጥቅምት', 'ኅዳር', 'ታኅሣሥ', 'ጥር', 'የካቲት',
  'መጋቢት', 'ሚያዝያ', 'ግንቦት', 'ሰኔ', 'ሐምሌ', 'ነሐሴ', 'ጳጉሜን',
];

const _etMonthsLatin = [
  'Mäskäräm', 'Teqemt', 'Hedar', 'Tahsas', 'Ter', 'Yäkatit',
  'Mägabit', 'Miyazya', 'Genbot', 'Säne', 'Hamle', 'Nähase', 'Pagumen',
];

/// 12 months of 30 days + a 13th month (Pagumen) of 5 days, or 6 in a leap
/// year (Ethiopian year % 4 == 3). Anchored to a single known pair rather than
/// a JDN constant, which keeps the leap-cycle boundaries exact.
int _etYearLength(int y) => (y % 4 == 3) ? 366 : 365;

EthiopianDate toEthiopian(DateTime g) {
  // 11 Sep 2024 (Gregorian) == 1 Mäskäräm 2017 (Ethiopian) — a recent anchor.
  final ref = DateTime.utc(2024, 9, 11);
  var days =
      DateTime.utc(g.year, g.month, g.day).difference(ref).inDays; // 0 = new year
  var year = 2017;
  if (days >= 0) {
    while (days >= _etYearLength(year)) {
      days -= _etYearLength(year);
      year++;
    }
  } else {
    while (days < 0) {
      year--;
      days += _etYearLength(year);
    }
  }
  return EthiopianDate(year, (days ~/ 30) + 1, (days % 30) + 1);
}

String _etMonth(int m, String loc) =>
    (loc == 'am' ? _etMonthsGeez : _etMonthsLatin)[m - 1];

/// Inverse of [toEthiopian]: the Gregorian date of an Ethiopian y/m/d.
DateTime fromEthiopian(int year, int month, int day) {
  final ref = DateTime.utc(2024, 9, 11); // 1 Mäskäräm 2017
  var days = 0;
  if (year >= 2017) {
    for (var y = 2017; y < year; y++) {
      days += _etYearLength(y);
    }
  } else {
    for (var y = year; y < 2017; y++) {
      days -= _etYearLength(y);
    }
  }
  days += (month - 1) * 30 + (day - 1);
  final g = ref.add(Duration(days: days));
  return DateTime(g.year, g.month, g.day);
}

/// Days in an Ethiopian month: 30, except Pagumen (5, or 6 in a leap year).
int etMonthLength(int year, int month) =>
    month < 13 ? 30 : (_etYearLength(year) == 366 ? 6 : 5);

/// Header label for a month grid, e.g. `Tahsas 2019` / `ታኅሣሥ 2019`.
String etMonthYearLabel(int year, int month, String loc) =>
    '${_etMonth(month, loc)} $year';

String _wd(String loc, DateTime d, {bool abbr = false}) =>
    DateFormat(abbr ? 'EEE' : 'EEEE', loc).format(d);

String _eth(String loc, DateTime d, {String? wd, bool year = false}) {
  final e = toEthiopian(d);
  final date = year
      ? '${_etMonth(e.month, loc)} ${e.day}, ${e.year}'
      : '${_etMonth(e.month, loc)} ${e.day}';
  return wd == null ? date : '$wd, $date';
}

bool _et(CalendarSystem s) => s == CalendarSystem.ethiopian;

// Each function mirrors the exact DateFormat pattern it replaces.

String fmtMMMd(CalendarSystem s, String loc, DateTime d) =>
    _et(s) ? _eth(loc, d) : DateFormat('MMM d', loc).format(d);

String fmtMMMdy(CalendarSystem s, String loc, DateTime d) =>
    _et(s) ? _eth(loc, d, year: true) : DateFormat('MMM d, yyyy', loc).format(d);

String fmtEEEMMMdy(CalendarSystem s, String loc, DateTime d) => _et(s)
    ? _eth(loc, d, wd: _wd(loc, d, abbr: true), year: true)
    : DateFormat('EEE, MMM d, yyyy', loc).format(d);

String fmtEEEEMMMdy(CalendarSystem s, String loc, DateTime d) => _et(s)
    ? _eth(loc, d, wd: _wd(loc, d), year: true)
    : DateFormat('EEEE, MMM d, yyyy', loc).format(d);

String fmtEEEEMMMd(CalendarSystem s, String loc, DateTime d) => _et(s)
    ? _eth(loc, d, wd: _wd(loc, d))
    : DateFormat('EEEE, MMM d', loc).format(d);

String fmtEEEEMMMMdy(CalendarSystem s, String loc, DateTime d) => _et(s)
    ? _eth(loc, d, wd: _wd(loc, d), year: true)
    : DateFormat('EEEE, MMMM d, yyyy', loc).format(d);

String fmtMMMMy(CalendarSystem s, String loc, DateTime d) {
  if (!_et(s)) return DateFormat('MMMM yyyy', loc).format(d);
  final e = toEthiopian(d);
  return '${_etMonth(e.month, loc)} ${e.year}';
}

String fmtMMMMdy(CalendarSystem s, String loc, DateTime d) =>
    _et(s) ? _eth(loc, d, year: true) : DateFormat('MMMM d, yyyy', loc).format(d);

String fmtEEEMMMd(CalendarSystem s, String loc, DateTime d) => _et(s)
    ? _eth(loc, d, wd: _wd(loc, d, abbr: true))
    : DateFormat('EEE, MMM d', loc).format(d);
