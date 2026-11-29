import 'package:material_ui/material_ui.dart';

const String AppName = "Hamro Bid";

extension WidthSize on BuildContext {
  double widthOfPercentage(double percentage) {
    return MediaQuery.of(this).size.width * (percentage / 100);
  }
}

BoxShadow DownShadow = BoxShadow(
  color: Color(0x09000000),
  blurRadius: 12,
  offset: Offset.fromDirection(1.5, 4),
);
