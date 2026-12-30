import 'package:material_ui/material_ui.dart';

final activePage = ValueNotifier<int>(0);
final rootRefresh = ValueNotifier<bool>(false);
final myBidsActiveIdx = ValueNotifier<int>(0);
final authState = ValueNotifier<bool>(true);

final ValueNotifier<int> pfpVersion = ValueNotifier(0);

final ValueNotifier<int> loginPageIdx = ValueNotifier(0);
