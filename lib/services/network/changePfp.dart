import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/network/addItem.dart';
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/refreshAuth.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:http/http.dart' as http;

Future<void> changePfp({required String imgpath, bool retry = true}) async {
  final uri = Uri.parse(Api.pfp);
  final token = Session.accessToken;
  final req = http.MultipartRequest("PATCH", uri);
  
  if (token != null) {
    req.headers.addAll({"Cookie": "access_token=$token"});
  }
  req.files.add(
    await http.MultipartFile.fromPath(
      "file",
      imgpath,
      contentType: mediaTypeFor(imgpath),
    ),
  );
  final res = await http.Response.fromStream(await req.send());
  if (res.statusCode == 401 && retry) {
    final reauth = await refreshAuth();
    if (reauth.ok) {
      return changePfp(imgpath: imgpath, retry: false);
    }
    throw reauth.err ?? APIError.from(401, res.body);
  }
  if (res.statusCode != 200 && res.statusCode != 201) {
    throw APIError.from(res.statusCode, res.body);
  }
}
