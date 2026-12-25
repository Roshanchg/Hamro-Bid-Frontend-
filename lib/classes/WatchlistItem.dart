import 'package:hamro_bid/classes/Items.dart';

class WatchlistItems extends PublicItems {
  final String watchlistId;

  WatchlistItems({
    required super.id,
    super.sellerId,
    required super.title,
    super.desc,
    required super.condition,
    required super.category,
    required super.startingBid,
    required super.incrementAmount,
    required super.createdAt,
    required super.endTime,
    super.currentPrice,
    super.sellerName,
    super.imageFilenames,
    required this.watchlistId,
  });

  factory WatchlistItems.fromJson(Map<String, dynamic> j) {
    final base = PublicItems.fromJson(j);
    final wl = j["watchlist"] as Map<String, dynamic>? ?? const {};
    return WatchlistItems(
      id: base.id,
      sellerId: base.sellerId,
      title: base.title,
      desc: base.desc,
      condition: base.condition,
      category: base.category,
      startingBid: base.startingBid,
      incrementAmount: base.incrementAmount,
      createdAt: base.createdAt,
      endTime: base.endTime,
      currentPrice: base.currentPrice,
      sellerName: base.sellerName,
      imageFilenames: base.imageFilenames,
      watchlistId: wl["id"] as String,
    );
  }

  @override
  WatchlistItems copyWith({int? currentPrice, DateTime? endTime}) =>
      WatchlistItems(
        id: id,
        sellerId: sellerId,
        title: title,
        desc: desc,
        condition: condition,
        category: category,
        startingBid: startingBid,
        incrementAmount: incrementAmount,
        createdAt: createdAt,
        endTime: endTime ?? this.endTime,
        currentPrice: currentPrice ?? this.currentPrice,
        sellerName: sellerName,
        imageFilenames: imageFilenames,
        watchlistId: watchlistId,
      );
}
