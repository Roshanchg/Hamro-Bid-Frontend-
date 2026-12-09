String getDisplayName(String name) {
  String finalName = name;
  var arr = finalName.split(" ");
  finalName = arr[0];
  for (var i in arr.sublist(1)) {
    finalName = "$finalName ${i[0]}";
  }
  return finalName;
}

String prettyAmountD(double amount) {
  String amountStr = amount.toString();
  return amountStr;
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
