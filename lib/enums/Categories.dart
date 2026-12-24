import 'package:material_ui/material_ui.dart';

enum CATEGORIES { phone, bikes, laptops, others }

extension CategoriesExtension on CATEGORIES {
  String get DisplayName {
    switch (this) {
      case CATEGORIES.phone:
        return "Phone";
      case CATEGORIES.bikes:
        return "Bike";

      case CATEGORIES.laptops:
        return "Laptop";

      case CATEGORIES.others:
        return "Other";
    }
  }

  IconData get DisplayIcon {
    switch (this) {
      case CATEGORIES.phone:
        return Icons.phone_android;

      case CATEGORIES.bikes:
        return Icons.pedal_bike_sharp;

      case CATEGORIES.laptops:
        return Icons.laptop;

      case CATEGORIES.others:
        return Icons.menu_book_outlined;
    }
  }

  String get Desc {
    switch (this) {
      case CATEGORIES.phone:
        return "Smartphones, Tablets, etc";
      case CATEGORIES.bikes:
        return "MotorBike, bicycles, etc";

      case CATEGORIES.laptops:
        return "Laptop, Macbooks, etc";

      case CATEGORIES.others:
        return "Other misc items";
    }
  }
}
