import 'package:hamro_bid/classes/User.dart';

User getUser() {
  User user = User.instance;
  user.name = "Ram Bahadur";
  return user;
}
