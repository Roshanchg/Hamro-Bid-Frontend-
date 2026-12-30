import "dart:convert";
import "dart:developer";

import "package:hamro_bid/classes/User.dart";
import "package:hamro_bid/services/network/errors/APIError.dart";
import "package:hamro_bid/services/network/login.dart";
import "package:hamro_bid/services/network/requiredConstants.dart";
import "package:http/http.dart" as http;

Future<({bool ok, APIError? err})> register(
  String email,
  String password,
  String name,
) async {
  var response = await http.post(
    Uri.parse(Api.register),
    headers: {"Content-type": Api.jsonContentType},
    body: jsonEncode({"email": email, "password": password, "full_name": name}),
  );
  log("status: ${response.statusCode}\nBody: ${response.body}");
  if (response.statusCode == 200) {
    try {
      final body = jsonDecode(response.body);
      User user = User.fromJson(body["user"]);
      log("Successful Register");
      final resp = await login(user.email, password);
      if (!resp.ok) {
        log("Unable to Login");
      }
      return (ok: true, err: null);
    } on Exception {
      return (
        ok: false,
        err: APIError(error_type: "Client Error", msg: "Unable to Parse user"),
      );
    }
  } else if (response.statusCode > 400 && response.statusCode < 600) {
    var st = APIError.from(response.statusCode, response.body);
    // log("error type:${st.error_type}\nmsg: ${st.msg}");
    return (ok: false, err: st);
  }
  return (ok: false, err: null);
}
