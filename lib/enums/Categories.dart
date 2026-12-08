import 'package:material_ui/material_ui.dart';

enum CATEGORIES { PHONE, BIKES, LAPTOPS, OTHERS }

extension CategoriesExtension on CATEGORIES {
  String get DisplayName {
    switch (this) {
      case CATEGORIES.PHONE:
        return "Phone";
      case CATEGORIES.BIKES:
        return "Bike";

      case CATEGORIES.LAPTOPS:
        return "Laptop";

      case CATEGORIES.OTHERS:
        return "Other";
    }
  }

  IconData get DisplayIcon {
    switch (this) {
      case CATEGORIES.PHONE:
        return Icons.phone_android;

      case CATEGORIES.BIKES:
        return Icons.pedal_bike_sharp;

      case CATEGORIES.LAPTOPS:
        return Icons.laptop;

      case CATEGORIES.OTHERS:
        return Icons.menu_book_outlined;
    }
  }

  String get Desc {
    switch (this) {
      case CATEGORIES.PHONE:
        return "Smartphones, Tablets, etc";
      case CATEGORIES.BIKES:
        return "MotorBike, bicycles, etc";

      case CATEGORIES.LAPTOPS:
        return "Laptop, Macbooks, etc";

      case CATEGORIES.OTHERS:
        return "Other misc items";
    }
  }
}
