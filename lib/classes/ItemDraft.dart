import 'package:hamro_bid/enums/Categories.dart';
import 'package:hamro_bid/enums/Conditions.dart';
import 'package:image_picker/image_picker.dart';

class ItemDraft {
  final String title;
  final String? description;
  final CONDITIONS condition;
  final CATEGORIES category;
  final DateTime endTime;
  final int durationMins;
  final int startingBid;
  final int reserveBid;
  final int incrementAmount;
  final List<String> imagePaths;

  const ItemDraft({
    required this.title,
    required this.description,
    required this.condition,
    required this.category,
    required this.endTime,
    required this.durationMins,
    required this.startingBid,
    required this.reserveBid,
    required this.incrementAmount,
    required this.imagePaths,
  });

  List<XFile> get images => imagePaths.map(XFile.new).toList();
}
