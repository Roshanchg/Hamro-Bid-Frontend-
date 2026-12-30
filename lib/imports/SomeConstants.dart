import 'package:material_ui/material_ui.dart';

const String AppName = "Hamro Bid";

extension WidthSize on BuildContext {
  double widthOfPercentage(double percentage) {
    return MediaQuery.of(this).size.width * (percentage / 100);
  }
}

extension HeightSize on BuildContext {
  double heightOfPercentage(double percentage) {
    return MediaQuery.of(this).size.height * (percentage / 100);
  }
}

BoxShadow DownShadow = BoxShadow(
  color: Color(0x10000000),
  blurRadius: 14,
  offset: Offset.fromDirection(1.5, 2),
);
