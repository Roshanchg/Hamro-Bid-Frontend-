import "dart:convert";
import "dart:developer";

import "package:hamro_bid/classes/User.dart";
import "package:hamro_bid/classes/UserCache.dart";
import "package:hamro_bid/pages/navigation.dart";
import "package:hamro_bid/services/GoogleAuth.dart";
import "package:hamro_bid/services/WsService.dart";
import "package:hamro_bid/services/jwt.dart";
import "package:hamro_bid/services/network/errors/APIError.dart";
import "package:hamro_bid/services/network/getStates.dart";
import "package:hamro_bid/services/network/requiredConstants.dart";
import 'package:http/http.dart' as http;

Future<bool> isAuthenticated() async {
  return Session.isAuthenticated;
}

class Session {
  static User? _current;
  static String? _accessToken;
  static User? get current => _current;
  static bool get isAuthenticated => _current != null;
  static String? get accessToken => _accessToken;
  static void set({required User u, required String accessToken}) {
    _current = u;
    _accessToken = accessToken;
  }

  static void clear() => _current = null;
}

Future<void> logout() async {
  Session.clear();
  UserCache.clear();
  UserStatsStore.clear();
  TokenStore.clear();
  Wsservice.instance.disconnect();
}

Future<({bool ok, APIError? err})> handleOauth() async {
  final idToken = await GoogleAuthService.instance.signInAndGetIdToken();
  if (idToken == null) {
    return (
      ok: false,
      err: APIError(error_type: "Client Error", msg: "Google OAuth failure"),
    );
  }
  final response = await http.post(
    Uri.parse("${Api.users}auth/google"),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({"id_token": idToken}),
  );
  if (response.statusCode == 200) {
    try {
      final setCookie = response.headers["set-cookie"];
      final cl = setCookie!.split(",");
      final String accessToken = cl[0].split(";")[0].trim().split("=")[1];
      final String refreshToken = cl[1].split(";")[0].trim().split("=")[1];
      // log("Access:$accessToken");
      // log("REFRESH:$refreshToken");
      final body = jsonDecode(response.body);
      await logout();
      User user = User.fromJson(body["user"]);
      Session.set(u: user, accessToken: accessToken);
      UserCache.save(user);
      TokenStore.save(accessToken, refreshToken);
      authState.value = true;
      log("Successful login");

      return (ok: true, err: null);
    } on Exception {
      return (
        ok: false,
        err: APIError(
          error_type: "Client Error",
          msg: "Unable to store jwt tokens.",
        ),
      );
    }
  } else {
    return (ok: false, err: APIError.from(response.statusCode, response.body));
  }
}
