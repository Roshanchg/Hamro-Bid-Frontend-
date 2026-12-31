class Api {
  // static const String base = "http://192.168.64.40:8000/api/v1";
  // static const String basews = "ws://192.168.64.40:8000/api/v1";

  static const String base = "https://bombaclatt.dpdns.org/api/v1";
  static const String basews = "wss://bombaclatt.dpdns.org/api/v1";
  static const String users = "$base/users/";
  static const String userstats = "${users}stats";

  static const String userActiveBids = "$base/myActivebids";

  static const String watchlists = "$base/watchlists/";
  static const String refresh = "${users}refresh";
  static const String items = "$base/items/";
  static const String itemImage = "${items}image/";
  static const String myActiveListing = "${items}myActive";
  static const String wins = "${items}wins";
  static const String loss = "${items}loss";

  static const String login = "${users}login";
  static const String register = "${users}register";

  static const String test = "$base/test";
  static const String me = "${users}whoami";
  static const String pfp = "${users}pfp";

  static const ws = "$basews/ws";

  static const String jsonContentType = "application/json";
}
