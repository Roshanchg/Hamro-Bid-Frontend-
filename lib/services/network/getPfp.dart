import 'dart:developer';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:http/http.dart' as http;

Future<({bool ok, APIError? err})> getPfp() async {
  var res = await http.get(Uri.parse(Api.pfp));
  if (res.statusCode == 200) {
    final bytes = res.bodyBytes;
    Image.memory(bytes);
  }
  return (ok: true, err: null);
}
