import 'package:hamro_bid/enums/Categories.dart';
import 'package:material_ui/material_ui.dart';

enum FILTERS { ALL, PHONE, BIKES, LAPTOPS, OTHERS }

extension FiltersExtension on FILTERS {
  String get DisplayName {
    switch (this) {
      case FILTERS.ALL:
        return "All";
      case FILTERS.PHONE:
        return "Phone";
      case FILTERS.BIKES:
        return "Bike";

      case FILTERS.LAPTOPS:
        return "Laptop";

      case FILTERS.OTHERS:
        return "Other";
    }
  }

  IconData get DisplayIcon {
    switch (this) {
      case FILTERS.ALL:
        return Icons.dashboard_outlined;
      case FILTERS.PHONE:
        return Icons.phone_android;

      case FILTERS.BIKES:
        return Icons.pedal_bike_sharp;

      case FILTERS.LAPTOPS:
        return Icons.laptop;

      case FILTERS.OTHERS:
        return Icons.menu_book_outlined;
    }
  }

  String get Desc {
    switch (this) {
      case FILTERS.ALL:
        return "Every";
      case FILTERS.PHONE:
        return "Phone";
      case FILTERS.BIKES:
        return "Bike";

      case FILTERS.LAPTOPS:
        return "Laptop";

      case FILTERS.OTHERS:
        return "Other";
    }
  }

  CATEGORIES? get ToCat {
    switch (this) {
      case FILTERS.ALL:
        return null;
      case FILTERS.PHONE:
        return CATEGORIES.PHONE;
      case FILTERS.BIKES:
        return CATEGORIES.BIKES;

      case FILTERS.LAPTOPS:
        return CATEGORIES.LAPTOPS;

      case FILTERS.OTHERS:
        return CATEGORIES.OTHERS;
    }
  }
}
