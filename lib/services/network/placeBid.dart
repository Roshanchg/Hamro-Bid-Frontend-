import 'dart:developer';

import 'package:hamro_bid/services/auth.dart' show Session;
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/refreshAuth.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:http/http.dart' as http;

Future<void> placeBid({
  required String itemId,
  required amount,
  bool retry = true,
}) async {
  final url = Uri.parse("${Api.base}/${itemId}/bid")
      .replace(queryParameters: {"amount": amount.toString()});

  final token = Session.accessToken;
  final res = await http.post(
    url,
    headers: {
      "Content-Type": "application/json",
      if (token != null) "Cookie": "access_token=$token",
    },
  );

  if (res.statusCode == 401 && retry) {
    final refRes = await refreshAuth();
    if (refRes.ok) {
      return placeBid(itemId: itemId, amount: amount, retry: false);
    }
    throw refRes.err ?? APIError.from(401, res.body);
  }
  if (res.statusCode != 200 && res.statusCode != 201) {
    throw APIError.from(res.statusCode, res.body);
  }
}
