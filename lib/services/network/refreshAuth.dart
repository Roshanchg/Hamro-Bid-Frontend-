import 'dart:developer';

import 'package:hamro_bid/pages/navigation.dart';
import 'package:hamro_bid/services/jwt.dart';
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:hamro_bid/services/network/whoami.dart';
import 'package:http/http.dart' as http;

Future<({bool ok, APIError? err})> refreshAuth() async {
  final refreshToken = await TokenStore.refresh();
  if (refreshToken == null) {
    authState.value = false;
    return (
      ok: false,
      err: APIError(
        error_type: "Client Side",
        msg: "No Refresh Token Found, maybe login again",
      ),
    );
  }
  final res = await http.post(
    Uri.parse(Api.refresh),
    headers: {
      "Content-type": Api.jsonContentType,
      "Cookie": "refresh_token=$refreshToken",
    },
  );
  if (res.statusCode == 200) {
    var cookie = res.headers["set-cookie"];
    if (cookie == null) {
      authState.value = false;
      return (
        ok: false,
        err: APIError(
          error_type: "Server Error",
          msg: "No Cookie Was Sent, Maybe login again",
        ),
      );
    }
    var accessToken = cookie.split(";")[0].split("=")[1];
    await TokenStore.save(accessToken, refreshToken);
    final aresp = await whoami();
    if (!aresp.ok) {
      authState.value = false;
      return (
        ok: false,
        err: APIError(
          error_type: "Client Error",
          msg: "Unable to set user in cache",
        ),
      );
    }
    authState.value = true;
    return (ok: true, err: null);
  } else {
    return (ok: false, err: APIError.from(res.statusCode, res.body));
  }
}
