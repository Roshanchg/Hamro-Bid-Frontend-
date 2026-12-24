import 'dart:convert';

import 'package:hamro_bid/classes/User.dart';
import 'package:hamro_bid/classes/UserCache.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/jwt.dart';
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/refreshAuth.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:http/http.dart' as http;

Future<({bool ok, APIError? err})> whoami() async {
  final String? access = await TokenStore.access();
  if (access == null) {
    return (
      ok: false,
      err: APIError(error_type: "Client Error", msg: "No Access Token Found"),
    );
  }
  final res = await http.get(
    Uri.parse(Api.me),
    headers: {"Cookie": "access_token=$access"},
  );

  //   {
  //     "id": "5b961df4-7ee4-4c73-8a83-5ad96f406c5d",
  //     "email": "chgroshan6@gmail.com",
  //     "full_name": "Roshan Chaulagain",
  //     "created_at": "2026-12-19T16:43:25.032466Z",
  //     "profile_img_path": "53de493a-e728-4572-8e52-db92b0781742.jpg"
  // }

  if (res.statusCode == 200) {
    try {
      User user = User.fromJson(jsonDecode(res.body));
      UserCache.save(user);
      Session.set(u: user, accessToken: access);
      return (ok: true, err: null);
    } catch (_) {
      return (
        ok: false,
        err: APIError(
          error_type: "Invalid Response",
          msg: "Coundle make a user object",
        ),
      );
    }
  } else if (res.statusCode == 404) {
    return (
      ok: false,
      err: APIError(error_type: "Not Found", msg: "User Not Found"),
    );
  } else if (res.statusCode == 401) {
    final resp = await refreshAuth();
    if (resp.ok) {
      return (ok: true, err: null);
    }
    return (
      ok: false,
      err: APIError(error_type: "Not Found", msg: "User Not Found"),
    );
  } else {
    return (ok: false, err: APIError.from(res.statusCode, res.body));
  }
}
