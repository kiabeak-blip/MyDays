import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Which calendar the app displays dates in.
/// Hijri is intentionally held until a moon-sighting (AICP) data source exists —
/// an algorithmic Hijri would contradict the moon-sighting requirement.
enum CalendarSystem { gregorian, ethiopian }

class CalendarProvider extends ChangeNotifier {
  static const _key = 'app_calendar';

  CalendarSystem? _system; // null = follow the UI language
  CalendarSystem? get selected => _system;

  CalendarProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    switch (prefs.getString(_key)) {
      case 'gregorian':
        _system = CalendarSystem.gregorian;
      case 'ethiopian':
        _system = CalendarSystem.ethiopian;
    }
    if (_system != null) notifyListeners();
  }

  /// The calendar to actually display: the explicit choice, else a
  /// language default (Amharic → Ethiopian, everything else → Gregorian).
  CalendarSystem effective(String languageCode) =>
      _system ??
      (languageCode == 'am'
          ? CalendarSystem.ethiopian
          : CalendarSystem.gregorian);

  Future<void> setSystem(CalendarSystem s) async {
    _system = s;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, s.name);
  }
}
