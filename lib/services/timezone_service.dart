import 'package:shared_preferences/shared_preferences.dart';

import '../models/timezone.dart';

class TimeZoneService {
  TimeZoneService._();

  static final TimeZoneService instance = TimeZoneService._();

  static const _key = 'app_timezone';

  IndonesiaTimeZone _current = IndonesiaTimeZone.wib;

  IndonesiaTimeZone get current => _current;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _current = IndonesiaTimeZone.fromName(prefs.getString(_key));
  }

  Future<void> setTimeZone(IndonesiaTimeZone zone) async {
    if (_current == zone) return;
    _current = zone;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, zone.name);
  }
}
