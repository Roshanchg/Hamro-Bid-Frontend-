import 'dart:developer';

import 'package:hamro_bid/classes/Items.dart';
import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:hamro_bid/pages/majorWidgets/ActiveBidsList.dart';
import 'package:hamro_bid/pages/majorWidgets/LostBidsList.dart';
import 'package:hamro_bid/pages/majorWidgets/MyAuctionList.dart';
import 'package:hamro_bid/pages/majorWidgets/WonBidsList.dart';
import 'package:hamro_bid/pages/navigation.dart';
import 'package:hamro_bid/services/network/biddingsInfo.dart';
import 'package:material_ui/material_ui.dart';

class MyBiddingPage extends StatefulWidget {
  const MyBiddingPage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _MyBiddingPageState();
  }
}

class _MyBiddingPageState extends State<MyBiddingPage> {
  final double _heightPct = 65;
  List<bool> _isSelectedTab = [true, false, false, false];
  int activeCards = 14;
  int lostCards = 3;
  int wonBidsCards = 4;
  int myAuctionCards = 3;
  List<OwnedItems> _myActiveListings = [];
  List<PublicItems> _myWonBids = [];
  List<ActiveBidItem> _myLostBids = [];

  bool _loadingListings = true;
  List<ActiveBidItem> _myActiveBids = [];
  bool _loadingBids = true;
  @override
  void initState() {
    super.initState();
    myBidsActiveIdx.addListener(_onPageChange);
    _onPageChange();
  }

  void _onPageChange() async {
    _loadingListings = true;
    _loadingBids = true;
    for (int i = 0; i < _isSelectedTab.length; i++) {
      _isSelectedTab[i] = false;
    }
    _isSelectedTab[myBidsActiveIdx.value] = true;
    if (!mounted) return;
    await loadData();
    setState(() {});
  }

  Future<void> loadData() async {
    var data = [];
    try {
      switch (myBidsActiveIdx.value) {
        case 0:
          _myActiveBids = await getMyActiveBids();
          if (!mounted) return;
          _loadingBids = false;

        case 1:
          _myLostBids = await getMyLostBids();
          if (!mounted) return;
        case 2:
          _myWonBids = await getMyWonBids();
          if (!mounted) return;
        case 3:
          _myActiveListings = await getMyActiveListings();
          if (!mounted) return;
          _loadingListings = false;
      }
    } catch (e) {
      if (!mounted) return;
      log(e.toString());
    }
  }

  @override
  void dispose() {
    myBidsActiveIdx.removeListener(_onPageChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          alignment: AlignmentGeometry.centerStart,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "My Bids and Auctions",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight(750)),
              ),
              Text(
                "Real-time status of your bids and auctions",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight(400),
                  color: Colors.grey[850],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.maxFinite,
          decoration: BoxDecoration(
            color: BOXBACKGROUND,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.all(4),
          child: ToggleButtons(
            borderColor: Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            fillColor: Colors.transparent,
            selectedBorderColor: Colors.transparent,
            focusColor: Colors.transparent,
            splashColor: Colors.transparent,
            selectedColor: SEEDCOLOR,
            isSelected: _isSelectedTab,
            onPressed: (index) {
              myBidsActiveIdx.value = index;
              _onPageChange();
              if (!mounted) return;
              setState(() {});
            },
            children: [
              _buildTabButton(0, "Active Bids", context),
              _buildTabButton(1, "Lost Bids", context),
              _buildTabButton(2, "Won Bids", context),
              _buildTabButton(3, "My Auction", context),
            ],
          ),
        ),
        const SizedBox(height: 8),

        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: (_isSelectedTab[0] == true)
              ? ActiveBidsList(
                  height: MediaQuery.sizeOf(context).height / 100 * _heightPct,
                  data: _myActiveBids,
                )
              : (_isSelectedTab[1] == true)
              ? LostBidsList(
                  height: MediaQuery.sizeOf(context).height / 100 * _heightPct,
                  data: _myLostBids
                )
              : (_isSelectedTab[2] == true)
              ? WonBidsList(
                  height: MediaQuery.sizeOf(context).height / 100 * _heightPct,
                  data: _myWonBids
                )
              : MyAuctionList(
                  height: MediaQuery.sizeOf(context).height / 100 * _heightPct,
                  data: _myActiveListings,
                ),
        ),
      ],
    );
  }

  Widget _buildTabButton(int index, String txt, BuildContext context) {
    return Container(
      width: context.widthOfPercentage(22.4),
      height: double.infinity,
      alignment: Alignment.center,

      decoration: BoxDecoration(
        color: (_isSelectedTab[index] == true)
            ? Colors.white
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),

      child: Text(
        txt,
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight(550)),
      ),
    );
  }
}
