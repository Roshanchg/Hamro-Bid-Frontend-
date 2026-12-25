import 'package:hamro_bid/services/auth.dart' show Session;
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/refreshAuth.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:http/http.dart' as http;

Future<void> deleteWatchlist({
  required String itemId,
  bool retry = true,
}) async {
  final uri = Uri.parse(Api.watchlists)
      .replace(queryParameters: {"item_id": itemId});
  final token = Session.accessToken;
  final res = await http.delete(
    uri,
    headers: {
      "Content-Type": "application/json",
      if (token != null) "Cookie": "access_token=$token",
    },
  );

  if (res.statusCode == 401 && retry) {
    final refRes = await refreshAuth();
    if (refRes.ok) return deleteWatchlist(itemId: itemId, retry: false);
    throw refRes.err ?? APIError.from(401, res.body);
  }
  if (res.statusCode != 200 && res.statusCode != 204) {
    throw APIError.from(res.statusCode, res.body);
  }
}
