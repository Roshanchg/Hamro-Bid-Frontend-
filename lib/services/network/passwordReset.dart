import 'dart:convert';

import 'package:hamro_bid/services/auth.dart' show Session;
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:http/http.dart' as http;

Future<void> requestPasswordOtp({required String email}) async {
  final uri = Uri.parse("${Api.users}requestOtp");
  final token = Session.accessToken;

  final res = await http.post(
    uri,
    headers: {
      "Content-Type": "application/json",
      if (token != null) "Cookie": "access_token=$token",
    },
    body: jsonEncode({"email": email}),
  );

  if (res.statusCode != 200) throw APIError.from(res.statusCode, res.body);
}

Future<void> resetPassword({
  required String email,
  required String otp,
  required String newPassword,
}) async {
  final uri = Uri.parse("${Api.users}resetPassword");
  final token = Session.accessToken;

  final res = await http.patch(
    uri,
    headers: {
      "Content-Type": "application/json",
      if (token != null) "Cookie": "access_token=$token",
    },
    body: jsonEncode({"email": email, "otp": otp, "new_password": newPassword}),
  );

  if (res.statusCode != 200) throw APIError.from(res.statusCode, res.body);
}
