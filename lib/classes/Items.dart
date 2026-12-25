import 'package:hamro_bid/enums/Categories.dart';
import 'package:hamro_bid/enums/Conditions.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';

class PublicItems {
  final String id;
  final String? sellerId;
  final String title;
  final String? desc;
  final CONDITIONS condition;
  final CATEGORIES category;
  final int startingBid;
  final int incrementAmount;
  final DateTime createdAt;
  final DateTime endTime;
  final int? currentPrice;
  final String sellerName;
  final List<String> imageFilenames;

  PublicItems({
    required this.id,
    this.sellerId,
    required this.title,
    this.desc,
    required this.condition,
    required this.category,
    required this.startingBid,
    required this.incrementAmount,
    required this.createdAt,
    required this.endTime,
    this.currentPrice,
    this.sellerName = "Deleted user",
    this.imageFilenames = const [],
  });

  List<String> get imageUrls =>
      imageFilenames.map((f) => "${Api.items}/image/$f").toList();

  factory PublicItems.fromJson(Map<String, dynamic> j) {
    final inner = j["item"] is Map<String, dynamic>
        ? j["item"] as Map<String, dynamic>
        : j;
    return PublicItems(
      id: inner["id"] as String,
      sellerId: inner["seller_id"] as String?,
      title: inner["title"] as String,
      desc: inner["description"] as String?,
      condition: CONDITIONS.values.byName(inner["condition"] as String),
      category: CATEGORIES.values.byName(inner["category"] as String),
      startingBid: inner["starting_bid"] as int,
      incrementAmount: inner["increment_amount"] as int,
      createdAt: DateTime.parse(inner["created_at"] as String),
      endTime: DateTime.parse(inner["end_time"] as String),
      currentPrice: inner["current_price"] as int?,
      sellerName: j["seller_name"] as String? ?? "Deleted user",
      imageFilenames: (j["images"] as List<dynamic>? ?? []).cast<String>(),
    );
  }

  PublicItems copyWith({int? currentPrice, DateTime? endTime}) => PublicItems(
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
  );
}

class OwnedItems extends PublicItems {
  final int reserveBid;
  final String? currentBidder;

  OwnedItems({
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
    required this.reserveBid,
    this.currentBidder,
  });

  factory OwnedItems.fromJson(Map<String, dynamic> j) {
    final inner = j["item"] is Map<String, dynamic>
        ? j["item"] as Map<String, dynamic>
        : j;
    final base = PublicItems.fromJson(j);
    return OwnedItems(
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
      reserveBid: inner["reserve_bid"] as int,
      currentBidder: inner["current_bidder"] as String?,
    );
  }

  @override
  OwnedItems copyWith({int? currentPrice, DateTime? endTime}) => OwnedItems(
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
    reserveBid: reserveBid,
    currentBidder: currentBidder,
  );
}

class ActiveBidItem extends PublicItems {
  final int myTopBid;

  ActiveBidItem({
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
    required this.myTopBid,
  });

  factory ActiveBidItem.fromJson(Map<String, dynamic> j) {
    final base = PublicItems.fromJson(j);
    return ActiveBidItem(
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
      myTopBid: j["my_top_bid"] as int,
    );
  }

  @override
  ActiveBidItem copyWith({int? currentPrice, DateTime? endTime}) =>
      ActiveBidItem(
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
        myTopBid: myTopBid,
      );
}
