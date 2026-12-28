import "package:hamro_bid/classes/User.dart";
import "package:hamro_bid/classes/UserCache.dart";
import "package:hamro_bid/services/WsService.dart";
import "package:hamro_bid/services/jwt.dart";
import "package:hamro_bid/services/network/getStates.dart";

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
