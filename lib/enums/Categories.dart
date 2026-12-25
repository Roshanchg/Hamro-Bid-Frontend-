import 'package:material_ui/material_ui.dart';

enum CATEGORIES { phone, bike, laptop, other }

extension CategoriesExtension on CATEGORIES {
  String get DisplayName {
    switch (this) {
      case CATEGORIES.phone:
        return "Phone";
      case CATEGORIES.bike:
        return "Bike";

      case CATEGORIES.laptop:
        return "Laptop";

      case CATEGORIES.other:
        return "Other";
    }
  }

  IconData get DisplayIcon {
    switch (this) {
      case CATEGORIES.phone:
        return Icons.phone_android;

      case CATEGORIES.bike:
        return Icons.pedal_bike_sharp;

      case CATEGORIES.laptop:
        return Icons.laptop;

      case CATEGORIES.other:
        return Icons.menu_book_outlined;
    }
  }

  String get Desc {
    switch (this) {
      case CATEGORIES.phone:
        return "Smartphones, Tablets, etc";
      case CATEGORIES.bike:
        return "MotorBike, bicycles, etc";

      case CATEGORIES.laptop:
        return "Laptop, Macbooks, etc";

      case CATEGORIES.other:
        return "Other misc items";
    }
  }
}
