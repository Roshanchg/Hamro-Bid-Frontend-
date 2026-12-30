import 'dart:convert';

import 'package:hamro_bid/classes/Items.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/refreshAuth.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:http/http.dart' as http;

Future<List<PublicItems>> getBiddableItems({
  String? cat,
  String? q,
  int limit = 10,
  int offset = 0,
  bool retry = true,
}) async {
  Uri uri = Uri.parse(Api.items);

  if (cat == null && q == null) {
    uri = uri.replace(
      queryParameters: {"limit": "$limit", "offset": "$offset"},
    );
  } else if (cat != null && q != null) {
    uri = uri.replace(
      queryParameters: {
        "limit": "$limit",
        "offset": "$offset",
        "category": cat,
        "q": q,
      },
    );
  } else if (q != null) {
    uri = uri.replace(
      queryParameters: {"limit": "$limit", "offset": "$offset", "q": q},
    );
  } else if (cat != null) {
    uri = uri.replace(
      queryParameters: {
        "limit": "$limit",
        "offset": "$offset",
        "category": cat,
      },
    );
  }
  final token = Session.accessToken;
  final res = await http.get(
    uri,
    headers: {
      "Content-Type": "application/json",
      if (token != null) "Cookie": "access_token=$token",
    },
  );

  if (res.statusCode == 401 && retry) {
    final _resRef = await refreshAuth();
    if (_resRef.ok) {
      return getBiddableItems(limit: limit, offset: offset, retry: false);
    }
    throw _resRef.err ?? APIError.from(401, res.body);
  }
  if (res.statusCode != 200) throw APIError.from(res.statusCode, res.body);

  return (jsonDecode(res.body) as List<dynamic>)
      .whereType<Map<String, dynamic>>()
      .map(PublicItems.fromJson)
      .toList();
}
