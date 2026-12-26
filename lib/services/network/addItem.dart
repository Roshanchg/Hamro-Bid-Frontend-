import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:hamro_bid/classes/Items.dart';
import 'package:hamro_bid/enums/Categories.dart';
import 'package:hamro_bid/enums/Conditions.dart';
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/refreshAuth.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:http/http.dart';

Future<void> createItem({
  required String title,
  required String? description,
  required CONDITIONS condition,
  required CATEGORIES category,
  required DateTime endTime,
  required int startingBid,
  required int reserveBid,
  required int incrementAmount,
  required List<String> imagePaths,
  bool retry = true,
}) async {
  final uri = Uri.parse(Api.items);
  final token = Session.accessToken;

  final req = http.MultipartRequest('POST', uri);
  if (token != null) req.headers["Cookie"] = "access_token=$token";

  req.fields.addAll({
    "title": title,
    "description": description ?? "No Description Added",
    "condition": condition.name,
    "category": category.name,
    "end_time": endTime.toUtc().toIso8601String(),
    "starting_bid": "$startingBid",
    "reserve_bid": "$reserveBid",
    "increment_amount": "$incrementAmount",
  });

  for (final path in imagePaths) {
    req.files.add(
      await http.MultipartFile.fromPath(
        "userfiles",
        path,
        contentType: mediaTypeFor(path),
      ),
    );
  }
  log(req.fields.toString());
  final res = await http.Response.fromStream(await req.send());

  if (res.statusCode == 401 && retry) {
    final refRes = await refreshAuth();
    if (refRes.ok) {
      return createItem(
        title: title,
        description: description,
        condition: condition,
        category: category,
        endTime: endTime,
        startingBid: startingBid,
        reserveBid: reserveBid,
        incrementAmount: incrementAmount,
        imagePaths: imagePaths,
        retry: false,
      );
    }
    throw refRes.err ?? APIError.from(401, res.body);
  }
  if (res.statusCode != 200 && res.statusCode != 201) {
    throw APIError.from(res.statusCode, res.body);
  }
}

MediaType mediaTypeFor(String path) {
  final ext = path.split('.').last.toLowerCase();
  switch (ext) {
    case 'png':
      return MediaType('image', 'png');
    case 'jpg':
    case 'jpeg':
      return MediaType('image', 'jpeg');
    default:
      throw FormatException("Unsupported image type: $ext");
  }
}
