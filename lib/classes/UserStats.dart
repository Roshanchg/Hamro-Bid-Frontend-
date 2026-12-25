class UserStats {
  final int activeBids;
  final int watchlists;
  final int activeListings;
  final int wins;

  UserStats({
    required this.activeBids,
    required this.watchlists,
    required this.activeListings,
    required this.wins,
  });

  factory UserStats.fromJson(Map<String, dynamic> j) => UserStats(
    activeBids: j["active_bids"] as int,
    watchlists: j["watchlists"] as int,
    activeListings: j["active_listings"] as int,
    wins: j["wins"] as int,
  );
}