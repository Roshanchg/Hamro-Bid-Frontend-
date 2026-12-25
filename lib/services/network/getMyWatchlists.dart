import 'dart:convert';
import 'dart:developer';

import 'package:hamro_bid/classes/WatchlistItem.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/refreshAuth.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:http/http.dart' as http;

Future<List<WatchlistItems>> getMyWatchlists({
  int limit = 10,
  int offset = 0,
  bool retry = true,
}) async {
  final uri = Uri.parse(Api.watchlists)
      .replace(queryParameters: {"limit": "$limit", "offset": "$offset"});
  final token = Session.accessToken;
  final res = await http.get(
    uri,
    headers: {
      "Content-Type": "application/json",
      if (token != null) "Cookie": "access_token=$token",
    },
  );
  log(res.body);
  if (res.statusCode == 401 && retry) {
    final _resRef = await refreshAuth();
    if (_resRef.ok) {
      return getMyWatchlists(limit: limit, offset: offset, retry: false);
    }
    throw _resRef.err ?? APIError.from(401, res.body);
  }
  if (res.statusCode != 200) throw APIError.from(res.statusCode, res.body);

  return (jsonDecode(res.body) as List<dynamic>)
      .whereType<Map<String, dynamic>>()
      .map(WatchlistItems.fromJson)
      .toList();
}
