import 'dart:developer';

import 'package:hamro_bid/services/network/deleteWatchlist.dart';
import 'package:hamro_bid/services/network/getMyWatchlists.dart';
import 'package:hamro_bid/services/network/postWatchlist.dart';

class WatchlistStore {
  static final Set<String> itemIds = {};

  static Future<void> load() async {
    final wl = await getMyWatchlists(limit: 20);
    itemIds
      ..clear()
      ..addAll(wl.map((e) => e.id));
  }

  static bool contains(String itemId) => itemIds.contains(itemId);

  static Future<void> toggle(String itemId) async {
    final currentlyIn = itemIds.contains(itemId);
    if (currentlyIn) {
      itemIds.remove(itemId);
      try {
        await deleteWatchlist(itemId: itemId);
      } catch (e) {
        itemIds.add(itemId);
        log(e.toString());

        rethrow;
      }
    } else {
      itemIds.add(itemId);
      try {
        await postWatchlist(itemId: itemId);
      } catch (e) {
        itemIds.remove(itemId);
        log(e.toString());
        rethrow;
      }
    }
  }
}
