enum CONDITIONS { MINT, GOOD, FAIR }

extension ConditionsExtesion on CONDITIONS {
  String get DisplayName {
    switch (this) {
      case CONDITIONS.MINT:
        return "Mint Condition";
      case CONDITIONS.GOOD:
        return "Good Condition";
      case CONDITIONS.FAIR:
        return "Fair Condition";
    }
  }

  String get Desc {
    switch (this) {
      case CONDITIONS.MINT:
        return "Nearly new condition, no scratches. Flawless";
      case CONDITIONS.GOOD:
        return "Very good condition, 100% functional";
      case CONDITIONS.FAIR:
        return "Noticable scratches, operative";
    }
  }
}
