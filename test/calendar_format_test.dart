import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mydays/providers/calendar_provider.dart';
import 'package:mydays/utils/calendar_format.dart';

void main() {
  setUpAll(() => initializeDateFormatting());

  group('Ethiopian conversion', () {
    test('New Year anchors land on Mäskäräm 1', () {
      // 11 Sep 2024 = EC 2017-01-01 (recent, well-published).
      expect(_ymd(toEthiopian(DateTime(2024, 9, 11))), [2017, 1, 1]);
      // 12 Sep 2023 = EC 2016-01-01 (EC 2015 was a leap year).
      expect(_ymd(toEthiopian(DateTime(2023, 9, 12))), [2016, 1, 1]);
      // 12 Sep 2007 = EC 2000-01-01 (Ethiopian Millennium).
      expect(_ymd(toEthiopian(DateTime(2007, 9, 12))), [2000, 1, 1]);
    });

    test('Day before New Year is Pagumen', () {
      // EC 2016 is not a leap year, so its last day is Pagumen 5.
      expect(_ymd(toEthiopian(DateTime(2024, 9, 10))), [2016, 13, 5]);
    });

    test('Mid-year date', () {
      // 30 Dec 2026 = Tahsas (month 4) 21, EC 2019.
      expect(_ymd(toEthiopian(DateTime(2026, 12, 30))), [2019, 4, 21]);
    });

    test('fromEthiopian is the exact inverse of toEthiopian', () {
      // Walk a full span across a leap boundary and round-trip every day.
      for (var g = DateTime(2023, 1, 1);
          g.isBefore(DateTime(2028, 1, 1));
          g = g.add(const Duration(days: 1))) {
        final e = toEthiopian(g);
        final back = fromEthiopian(e.year, e.month, e.day);
        expect([back.year, back.month, back.day], [g.year, g.month, g.day]);
      }
    });

    test('Month lengths: 30 days, Pagumen 5 or 6 in a leap year', () {
      expect(etMonthLength(2019, 4), 30);
      expect(etMonthLength(2016, 13), 5); // EC 2016 not leap
      expect(etMonthLength(2015, 13), 6); // EC 2015 leap (2015 % 4 == 3)
    });
  });

  test('Gregorian formatting is unchanged from DateFormat', () {
    const g = CalendarSystem.gregorian;
    expect(fmtMMMd(g, 'en', DateTime(2026, 12, 30)), 'Dec 30');
    expect(fmtMMMMy(g, 'en', DateTime(2026, 12, 30)), 'December 2026');
  });

  test('Ethiopian label composes month name, day and year', () {
    const e = CalendarSystem.ethiopian;
    expect(fmtMMMMy(e, 'en', DateTime(2026, 12, 30)), 'Tahsas 2019');
    expect(fmtMMMdy(e, 'en', DateTime(2026, 12, 30)), 'Tahsas 21, 2019');
  });
}

List<int> _ymd(EthiopianDate d) => [d.year, d.month, d.day];
