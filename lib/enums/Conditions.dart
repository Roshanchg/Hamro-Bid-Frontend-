enum CONDITIONS { mint, good, fair }

extension ConditionsExtesion on CONDITIONS {
  String get DisplayName {
    switch (this) {
      case CONDITIONS.mint:
        return "Mint Condition";
      case CONDITIONS.good:
        return "Good Condition";
      case CONDITIONS.fair:
        return "Fair Condition";
    }
  }

  String get Desc {
    switch (this) {
      case CONDITIONS.mint:
        return "Nearly new condition, no scratches. Flawless";
      case CONDITIONS.good:
        return "Very good condition, 100% functional";
      case CONDITIONS.fair:
        return "Noticable scratches, operative";
    }
  }
}
