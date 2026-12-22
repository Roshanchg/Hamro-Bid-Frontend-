import 'dart:convert';

class ValidationError {
  final String type;
  final List<String> loc;
  final String msg;

  ValidationError({required this.type, required this.loc, required this.msg});

  factory ValidationError.fromJson(Map<String, dynamic> json) {
    final _type = json["type"] ?? "Unknown";
    List<String> _loc = [];
    for (var l in json["loc"]) {
      _loc.add(l);
    }
    String _msg = json["msg"] ?? "Unknown Message";
    // if (_loc.length > 1) {
    //   _msg = "${_loc[1]}: $_msg";
    // }
    return ValidationError(type: _type, loc: _loc, msg: _msg);
  }
}

// example error
// {
//   "detail":[
//     {
//     "type":"value_error",
//     "loc":["body","email"],
//     "msg":"value is not a valid email address: An email address must have an @-sign.",
//     "input":"ffffff",
//     "ctx":{"reason":"An email address must have an @-sign."}
//     },
//     {
//     "type":"string_too_short",
//     "loc":["body","password"],
//     "msg":"String should have at least 8 characters",
//     "input":"cc",
//     "ctx":{"min_length":8}
//     }
//   ]
// }
