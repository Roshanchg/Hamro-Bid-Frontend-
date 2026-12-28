import 'dart:developer';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

String getDisplayName(String name) {
  String finalName = name;
  var arr = finalName.split(" ");
  finalName = arr[0];
  for (var i in arr.sublist(1)) {
    finalName = "$finalName ${i[0]}";
  }
  return finalName;
}

String prettyAmountI(int amount) {
  String amountStr = amount.toString();
  String finalStr = "";
  int count = 0;
  int bound = 3;
  if (amountStr.length > 3) {
    for (int i = amountStr.length - 1; i >= 0; i--) {
      count++;
      finalStr += amountStr[i];
      if (count == bound && i != 0) {
        finalStr += ",";
        bound = 2;
        count = 0;
      }
    }
    finalStr = finalStr.split("").reversed.join();
    return finalStr;
  }
  return amountStr;
}

Future<void> dumpSecureStorage() async {
  final storage = const FlutterSecureStorage();
  final allValues = await storage.readAll();
  if (allValues.isEmpty) {
    log('Secure storage is empty.');
    return;
  }
  allValues.forEach((key, value) {
    log('KEY: $key  |  VALUE: $value');
  });
}

String formatLocal(
  DateTime dt, {
  bool year = true,
  bool month = true,
  bool monthName = false,
  bool day = true,
  bool hour = false,
  bool minute = false,
  bool second = false,
}) {
  const names = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec",
  ];
  final l = dt.toLocal();
  final parts = <String>[
    if (year) l.year.toString(),
    if (month)
      monthName ? names[l.month - 1] : l.month.toString().padLeft(2, '0'),
    if (day) l.day.toString().padLeft(2, '0'),
    if (hour) l.hour.toString().padLeft(2, '0'),
    if (minute) l.minute.toString().padLeft(2, '0'),
    if (second) l.second.toString().padLeft(2, '0'),
  ];
  return parts.join(' ');
}

String prettyTimesAgo(DateTime dt) {
  var seconds = DateTime.now().difference(dt);
  bool plural = true;
  if (seconds.isNegative) {
    return "INVALID";
  }
  if (seconds.inDays > 0) {
    if (seconds.inDays == 1) plural = false;
    return "${seconds.inDays} ${(plural) ? "days" : "day"} ago";
  }
  if (seconds.inHours > 0) {
    if (seconds.inHours == 1) plural = false;

    return "${seconds.inHours} ${(plural) ? "hours" : "hour"} ago";
  }
  if (seconds.inMinutes > 0) {
    if (seconds.inMinutes == 1) plural = false;

    return "${seconds.inMinutes} ${(plural) ? "mins" : "min"} ago";
  }
  if (seconds.inSeconds > 0) {
    if (seconds.inSeconds == 1) plural = false;

    return "${seconds.inSeconds} ${(plural) ? "sec" : "sec"} ago";
  } else {
    return "less than a second ago";
  }
}
