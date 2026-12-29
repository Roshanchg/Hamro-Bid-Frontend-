import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/classes/WatchlistItem.dart';
import 'package:hamro_bid/enums/Conditions.dart';
import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:hamro_bid/pages/loginPage.dart';
import 'package:hamro_bid/pages/majorWidgets/CountDownText.dart';
import 'package:hamro_bid/pages/views/liveBiddingPage.dart';
import 'package:hamro_bid/services/network/WatchListStore.dart';
import 'package:hamro_bid/services/network/getMyWatchlists.dart';
import 'package:hamro_bid/services/network/getPublicItem.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:hamro_bid/shared/usefulFunctions.dart';
import 'package:material_ui/material_ui.dart';

class WatchListPage extends StatefulWidget {
  const WatchListPage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _WatchListPageState();
  }
}

class _WatchListPageState extends State<WatchListPage> {
  bool _isLoading = true;

  List<WatchlistItems> _watchedItems = [];
  @override
  void initState() {
    super.initState();
    _fillItems();
  }

  void _fillItems() async {
    try {
      _watchedItems = await getMyWatchlists();
      if (!mounted) return;
    } catch (_) {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    }
    if (!mounted) return;
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      child: Column(
        spacing: 8,
        children: [
          Container(
            height: 50,
            decoration: BoxDecoration(color: Colors.transparent),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(children: [Text("${_watchedItems.length} items")]),
              ],
            ),
          ),
          (_isLoading)
              ? const Center(child: LinearProgressIndicator())
              : (_watchedItems.isEmpty)
              ? const Center(child: Text("No Items Watchlisted"))
              : SizedBox(
                  width: context.widthOfPercentage(100),
                  height: MediaQuery.sizeOf(context).height * 0.7,
                  child: ListView.builder(
                    itemCount: _watchedItems.length,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          _buildCard(index),
                          const SizedBox(height: 18),
                        ],
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildCard(int index) {
    final current = _watchedItems[index];
    return Container(
      width: context.widthOfPercentage(100),
      height: 360,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [DownShadow],
      ),
      child: Column(
        children: [
          Container(
            height: 215,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: "${Api.itemImage}${current.imageFilenames[0]}",
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,

                  placeholder: (context, url) {
                    return const Icon(Icons.device_unknown);
                  },
                  errorListener: (value) {
                    log(value.toString());
                  },
                  errorWidget: (context, url, error) {
                    return const Icon(Icons.device_unknown);
                  },
                ),
                Container(
                  decoration: BoxDecoration(),
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 2,
                          horizontal: 12,
                        ),
                        child: Text(
                          "● LIVE",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight(650),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            alignment: AlignmentGeometry.center,
                            padding: EdgeInsets.symmetric(
                              vertical: 2,
                              horizontal: 12,
                            ),
                            decoration: BoxDecoration(
                              color: SECONDARYCOLOR,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.timer_outlined,
                                  color: SEEDCOLOR,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),

                                Text(
                                  (current.endTime.isBefore(DateTime.now()))
                                      ? "Ended in "
                                      : "Ends in ",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight(550),
                                  ),
                                ),
                                (current.endTime.isBefore(DateTime.now()))
                                    ? Text(
                                        formatLocal(current.endTime),
                                        style: TextStyle(
                                          color: SEEDBG,
                                          fontWeight: FontWeight(550),
                                        ),
                                      )
                                    : CountdownText(
                                        endTime: current.endTime,
                                        textStyle: TextStyle(
                                          color: SEEDBG,
                                          fontWeight: FontWeight(550),
                                        ),
                                      ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: EdgeInsets.symmetric(vertical: 0, horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      current.title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight(650),
                      ),
                    ),
                    Text(
                      current.condition.DisplayName,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight(450),
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
                IconButton(
                  style: TextButton.styleFrom(backgroundColor: BOXBACKGROUND),
                  onPressed: () async {
                    await WatchlistStore.toggle(current.id);
                    if (!mounted) return;
                  },
                  icon: Icon(CupertinoIcons.heart_fill, color: Colors.red),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 7, horizontal: 16),
                decoration: BoxDecoration(
                  color: BOXBACKGROUND,
                  boxShadow: [DownShadow],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "CURRENT HIGHEST",
                          style: TextStyle(
                            fontWeight: FontWeight(650),
                            color: Colors.grey[800],
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          "Rs. ${(current.currentPrice != null) ? prettyAmountI(current.currentPrice!) : prettyAmountI(current.startingBid - current.incrementAmount)}",
                          style: TextStyle(
                            fontWeight: FontWeight(1000),
                            fontSize: 24,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: (DateTime.now().isAfter(current.endTime))
                            ? Colors.grey
                            : SEEDCOLOR,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: (DateTime.now().isAfter(current.endTime))
                                ? Colors.transparent
                                : SEEDCOLOR,
                            offset: Offset.fromDirection(1.5, 2),
                            blurRadius: 2,
                          ),
                        ],
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 4),
                      child: IconButton(
                        onPressed: () async {
                          if (DateTime.now().isAfter(current.endTime)) {
                            return;
                          }
                          final item = await getItemDetails(
                            item_id: current.id,
                          );
                          if (!mounted) return;
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => LiveBiddingPage(item: item),
                            ),
                          );
                        },
                        icon: Row(
                          children: [
                            Icon(Icons.gavel, color: Colors.white, size: 20),
                            Text(
                              (DateTime.now().isAfter(current.endTime))
                                  ? "Bidding Closed"
                                  : "Place Bid",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight(750),
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
