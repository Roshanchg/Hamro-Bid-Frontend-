import 'package:hamro_bid/classes/User.dart';
import 'package:hamro_bid/enums/Filters.dart';
import 'package:uuid/uuid.dart';

class Items {
  static const _uuid = Uuid();
  String id = _uuid.v4();
  User? user;
  String? img;
  String? name;
  String? desc;
  String? condition;
  double? startAmount;
  double? reserveAmount;
  double? incrementAmount;
  double? durationMinute;
  FILTERS? category;
  Items(
    User? this.user,
    String this.img,
    String this.name,
    String this.desc,
    String this.condition,
    double this.startAmount,
    double this.reserveAmount,
    double this.incrementAmount,
    double this.durationMinute,
    FILTERS this.category
  );
}
