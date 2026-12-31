import 'dart:convert';

import 'package:hamro_bid/services/network/errors/InternalError.dart';
import 'package:hamro_bid/services/network/errors/NotFoundError.dart';
import 'package:hamro_bid/services/network/errors/ValidationError.dart';

class APIError {
  final String error_type;
  final String msg;
  final String? extra;
  List<String>? loc;
  APIError({required this.error_type, required this.msg, this.loc, this.extra});

  factory APIError.from(int status_code, String body) {
    var bjson;
    try {
      bjson = jsonDecode(body);
    } catch (_) {
      return APIError(error_type: "Unknown", msg: "Unexcpected Error Occured");
    }
    switch (status_code) {
      case 422:
        final detail = bjson["detail"];
        String msg = "";
        List<ValidationError>? errs;
        List<String> _loc = [];
        if (detail is List) {
          errs = detail
              .map((e) => ValidationError.fromJson(e as Map<String, dynamic>))
              .toList();
        }
        if (errs != null) {
          for (var err in errs) {
            msg = (msg.isEmpty) ? err.msg : "$msg\n${err.msg}";
            _loc.add(err.loc[1]);
          }
        }
        return APIError(
          error_type: "Validation Error",
          msg: msg,
          loc: _loc,
          extra: detail.toString(),
        );
      case 406:
        return APIError(
          error_type: "Not Acceptable",
          msg: "Fields Not Acceptable",
          extra: body,
        );
      case 404:
        final err = NotFoundError.fromJson(bjson);
        return APIError(error_type: "Not Found", msg: err.detail);
      case 500:
        final err = InternalError.fromJson(bjson);
        return APIError(error_type: "Internal Error", msg: err.msg);
      case 403:
        return APIError(
          error_type: "Invalid Field",
          msg: "Maybe Invalid Field Values",
        );
      case 429:
        return APIError(
          error_type: "Limit Crossesd",
          msg: bjson["detail"] ?? "Unknown",
        );
      case 409:
        return APIError(
          error_type: "Invalid Method",
          msg: bjson['detail'] ?? "Invalid Method",
        );
      default:
        return APIError(error_type: "Unknown", msg: "Unknown Error");
    }
  }
}
