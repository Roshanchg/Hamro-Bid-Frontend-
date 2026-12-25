import 'dart:convert';

import 'package:hamro_bid/classes/Items.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/refreshAuth.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:http/http.dart' as http;

Future<List<OwnedItems>> getMyActiveListings({bool retry = true}) async {
  final uri = Uri.parse(Api.myActiveListing);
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
    if (refRes.ok) return getMyActiveListings(retry: false);
    throw refRes.err ?? APIError.from(401, res.body);
  }
  if (res.statusCode != 200) throw APIError.from(res.statusCode, res.body);

  final myName = Session.current?.name ?? "You";
  return (jsonDecode(res.body) as List<dynamic>)
      .whereType<Map<String, dynamic>>()
      .map((j) => OwnedItems.fromJson({...j, "seller_name": myName}))
      .toList();
}

Future<List<ActiveBidItem>> getMyActiveBids({bool retry = true}) async {
  final uri = Uri.parse(Api.userActiveBids);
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
    if (refRes.ok) return getMyActiveBids(retry: false);
    throw refRes.err ?? APIError.from(401, res.body);
  }
  if (res.statusCode != 200) throw APIError.from(res.statusCode, res.body);

  return (jsonDecode(res.body) as List<dynamic>)
      .whereType<Map<String, dynamic>>()
      .map(ActiveBidItem.fromJson)
      .toList();
}

Future<List<PublicItems>> getMyWonBids({bool retry = true}) async {
  final uri = Uri.parse(Api.wins);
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
    if (refRes.ok) return getMyWonBids(retry: false);
    throw refRes.err ?? APIError.from(401, res.body);
  }
  if (res.statusCode != 200) throw APIError.from(res.statusCode, res.body);

  return (jsonDecode(res.body) as List<dynamic>)
      .whereType<Map<String, dynamic>>()
      .map(PublicItems.fromJson)
      .toList();
}

Future<List<ActiveBidItem>> getMyLostBids({bool retry = true}) async {
  final uri = Uri.parse(Api.loss);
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
    if (refRes.ok) return getMyLostBids(retry: false);
    throw refRes.err ?? APIError.from(401, res.body);
  }
  if (res.statusCode != 200) throw APIError.from(res.statusCode, res.body);

  return (jsonDecode(res.body) as List<dynamic>)
      .whereType<Map<String, dynamic>>()
      .map(ActiveBidItem.fromJson)
      .toList();
}
