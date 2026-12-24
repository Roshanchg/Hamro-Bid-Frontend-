import 'dart:convert';

import 'package:hamro_bid/classes/User.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserCache {
  static const _key = "cached_user";
  static final _prefs = SharedPreferencesAsync();
  static Future<void> save(User u) async {
    await _prefs.setString(_key, jsonEncode(u.toJson()));
  }

  static Future<User?> load() async {
    final raw = await _prefs.getString(_key);
    if (raw == null) return null;
    try {
      return User.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  static Future<void> clear() async {
    await _prefs.remove(_key);
  }
}
