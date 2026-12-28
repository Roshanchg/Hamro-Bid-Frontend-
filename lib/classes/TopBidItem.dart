class TopBidItem {
  final String bidId;
  final int amount;
  final DateTime createdAt;
  final String userId;
  final String fullName;
  final int? currentPrice;

  TopBidItem({
    required this.bidId,
    required this.amount,
    required this.createdAt,
    required this.userId,
    required this.fullName,
    this.currentPrice,
  });

  factory TopBidItem.fromJson(Map<String, dynamic> j) => TopBidItem(
    bidId: j["bid"] as String,
    amount: j["amount"] as int,
    createdAt: DateTime.parse(j["created_at"] as String),
    userId: j["uid"] as String,
    fullName: j["full_name"] as String,
    currentPrice: j["current_price"] as int?,
  );

  Map<String, dynamic> toJson() => {
    "bid": bidId,
    "amount": amount,
    "created_at": createdAt.toUtc().toIso8601String(),
    "uid": userId,
    "full_name": fullName,
    "current_price": currentPrice,
  };
}
