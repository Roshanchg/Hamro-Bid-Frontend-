import "dart:convert";
import "dart:developer";

import "package:hamro_bid/classes/User.dart";
import "package:hamro_bid/classes/UserCache.dart";
import "package:hamro_bid/pages/navigation.dart";
import "package:hamro_bid/services/auth.dart";
import "package:hamro_bid/services/jwt.dart";
import "package:hamro_bid/services/network/errors/APIError.dart";
import "package:hamro_bid/services/network/requiredConstants.dart";
import "package:http/http.dart" as http;

Future<({bool ok, APIError? err})> login(String email, String password) async {
  var response = await http.post(
    Uri.parse(Api.login),
    headers: {"Content-type": Api.jsonContentType},
    body: jsonEncode({"email": email, "password": password}),
  );
  log("status: ${response.statusCode}\nBody: ${response.body}");
  if (response.statusCode == 200) {
    try {
      final setCookie = response.headers["set-cookie"];
      final cl = setCookie!.split(",");
      final String accessToken = cl[0].split(";")[0].trim().split("=")[1];
      final String refreshToken = cl[1].split(";")[0].trim().split("=")[1];
      log("Access:$accessToken");
      log("REFRESH:$refreshToken");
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
  } else if (response.statusCode > 400 && response.statusCode < 600) {
    var st = APIError.from(response.statusCode, response.body);
    // log("error type:${st.error_type}\nmsg: ${st.msg}");
    return (ok: false, err: st);
  }
  return (ok: false, err: null);
}
