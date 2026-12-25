class Api {
  static const String base = "http://192.168.64.40:8000/api/v1";
  static const String users = "$base/users/";
  static const String watchlists = "$base/watchlists/";
  static const String refresh = "${users}refresh";
  static const String items = "$base/items/";
  static const String login = "${users}login";
  static const String test = "$base/test";
  static const String me = "${users}whoami";
  static const String pfp = "${users}pfp";

  static Uri userById(String id) => Uri.parse("$users/$id");
  static Uri itemImages(String id, int pos) =>
      Uri.parse("$items/$id/images/$pos");

  static const String jsonContentType = "application/json";
}
