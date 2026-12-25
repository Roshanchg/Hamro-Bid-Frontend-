import 'dart:convert';

import 'package:hamro_bid/classes/UserStats.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/refreshAuth.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:http/http.dart' as http;



class UserStatsStore {
  static UserStats? _stats;
  static UserStats? get stats => _stats;

  static Future<UserStats> load({bool retry = true}) async {
    final uri = Uri.parse(Api.userstats);
    final token = Session.accessToken;
    final res = await http.get(
      uri,
      headers: {
        "Content-Type": "application/json",
        if (token != null) "Cookie": "access_token=$token",
      },
    );

    if (res.statusCode == 401 && retry) {
      final refRes = await refreshAuth();
      if (refRes.ok) return load(retry: false);
      throw refRes.err ?? APIError.from(401, res.body);
    }
    if (res.statusCode != 200) throw APIError.from(res.statusCode, res.body);

    final stats = UserStats.fromJson(
      jsonDecode(res.body) as Map<String, dynamic>,
    );
    _stats = stats;
    return stats;
  }

  static void clear() => _stats = null;
}
