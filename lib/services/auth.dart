import "dart:developer";

import "package:hamro_bid/classes/User.dart";
import "package:http/http.dart" as http;

Future<bool> isAuthenticated() async {
  return Session.isAuthenticated;
}

class Session {
  static User? _current;
  static User? get current => _current;
  static bool get isAuthenticated => _current != null;
  static void set(User u) => _current = u;
  static void clear() => _current = null;
}
