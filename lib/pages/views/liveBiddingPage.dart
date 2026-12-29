import 'dart:async';
import 'dart:developer';
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:hamro_bid/classes/Items.dart';
import 'package:hamro_bid/classes/TopBidItem.dart';
import 'package:hamro_bid/enums/Conditions.dart';
import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:hamro_bid/pages/majorWidgets/CountDownText.dart';
import 'package:hamro_bid/pages/navigation.dart';
import 'package:hamro_bid/services/WsService.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/network/WatchListStore.dart';
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/placeBid.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:hamro_bid/shared/usefulFunctions.dart';
import 'package:material_ui/material_ui.dart';

class LiveBiddingPage extends StatefulWidget {
  final PublicItems item;
  final bool owned;
  final int? reserveAmount;
  LiveBiddingPage({
    super.key,
    required this.item,
    this.owned = false,
    this.reserveAmount,
  });
  @override
  State<StatefulWidget> createState() {
    return _LiveBiddingPageState();
  }
}

class _LiveBiddingPageState extends State<LiveBiddingPage> {
  final TextEditingController _newBidCtlr = TextEditingController();
  final Wsservice wsservice = Wsservice.instance;
  bool _isPosting = false;
  bool _isUserTop = false;
  StreamSubscription? _wsSub;
  int _currentImageIdx = 0;
  int _oldImageIdx = 0;
  int _selectedBidAmount = 0;
  bool _eventLoading = true;
  int totalBids = 0;
  int totalWatchers = 0;
  String? _errText;

  List<TopBidItem> topBidders = [];
  @override
  void initState() {
    super.initState();
    _wsSub = wsservice.events.listen(_onWs);
    wsservice.connect();
    wsservice.subscribe(widget.item.id);
  }

  void _onWs(Map<String, dynamic> e) {
    log(e.toString());

    if (!mounted) return;
    switch (e["type"]) {
      case "data":
        final rawList = e["item"] as List<dynamic>;
        final parsed = <TopBidItem>[];
        for (final x in rawList) {
          parsed.add(TopBidItem.fromJson(x as Map<String, dynamic>));
        }
        if (!mounted) return;
        setState(() {
          topBidders = parsed;
          _eventLoading = false;
          _syncBidInput();
        });
      case "watchers":
        setState(() {
          totalWatchers = e["watchers"] as int;
          totalBids = e["bidders"] as int;
        });
      case "subscribed":
        break;
    }
  }

  void _syncBidInput() {
    if (topBidders.isEmpty) {
      _selectedBidAmount = widget.item.startingBid;
    } else {
      final top = topBidders.first.currentPrice ?? topBidders.first.amount;
      _selectedBidAmount = top + widget.item.incrementAmount;
    }
    _newBidCtlr.text = _selectedBidAmount.toString();
    setState(() {
      try {
        _isUserTop = topBidders.first.userId == Session.current?.id;
      } catch (_) {}
    });
  }

  @override
  void dispose() {
    _wsSub?.cancel();
    wsservice.unsubscribe(widget.item.id);
    _newBidCtlr.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            if (!mounted) return;
            rootRefresh.value = true;
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text(
          "Listing Details",
          style: TextStyle(
            color: SEEDCOLOR,
            fontSize: 20,
            fontWeight: FontWeight(600),
          ),
        ),
        backgroundColor: Colors.white,
      ),

      bottomSheet: (widget.owned)
          ? const SizedBox.shrink()
          : SafeArea(
              child: Container(
                height: 190,
                padding: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      offset: Offset.fromDirection(-1.5, 2),
                      spreadRadius: 2,
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: Column(
                  spacing: 8,
                  children: [
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: BOXBACKGROUND,
                            padding: EdgeInsets.symmetric(horizontal: 20),
                          ),
                          onPressed: () {
                            if (!mounted) return;
                            setState(() {
                              _selectedBidAmount += 100;
                              _newBidCtlr.text = _selectedBidAmount.toString();
                            });
                          },
                          child: Text(
                            "+ Rs. 100",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight(700),
                            ),
                          ),
                        ),
                        TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: BOXBACKGROUND,
                            padding: EdgeInsets.symmetric(horizontal: 20),
                          ),
                          onPressed: () {
                            if (!mounted) return;
                            setState(() {
                              _selectedBidAmount += 500;
                              _newBidCtlr.text = _selectedBidAmount.toString();
                            });
                          },
                          child: Text(
                            "+ Rs. 500",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight(700),
                            ),
                          ),
                        ),
                        TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: BOXBACKGROUND,
                            padding: EdgeInsets.symmetric(horizontal: 20),
                          ),
                          onPressed: () {
                            if (!mounted) return;
                            setState(() {
                              _selectedBidAmount += 1000;
                              _newBidCtlr.text = _selectedBidAmount.toString();
                            });
                          },
                          child: Text(
                            "+ Rs. 1000",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight(700),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      spacing: 12,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: EdgeInsetsGeometry.all(2),
                          decoration: BoxDecoration(
                            color: BOXBACKGROUND,
                            border: Border.all(color: Colors.black12, width: 1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              color: BOXBACKGROUND,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  offset: Offset(0, 0),
                                  spreadRadius: 2,
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                            width: MediaQuery.sizeOf(context).width * .4,
                            padding: EdgeInsets.symmetric(
                              vertical: 0,
                              horizontal: 10,
                            ),
                            child: Row(
                              spacing: 8,
                              children: [
                                Text(
                                  "Rs. ",
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 20,
                                    fontWeight: FontWeight(800),
                                  ),
                                ),
                                Expanded(
                                  child: TextField(
                                    controller: _newBidCtlr,
                                    keyboardType:
                                        TextInputType.numberWithOptions(
                                          decimal: false,
                                        ),
                                    onEditingComplete: () {
                                      setState(() {
                                        if (_newBidCtlr.text.isEmpty) {
                                          _newBidCtlr.text = "0";
                                          return;
                                        }
                                        _selectedBidAmount = int.parse(
                                          _newBidCtlr.text,
                                        );
                                      });
                                    },
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      errorText: _errText,
                                    ),
                                    style: TextStyle(
                                      fontWeight: FontWeight(800),
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width * .44,
                          child: TextButton(
                            style: TextButton.styleFrom(
                              alignment: AlignmentGeometry.center,
                              foregroundColor: Colors.white,
                              backgroundColor: (_isPosting || _isUserTop)
                                  ? Colors.grey
                                  : SEEDCOLOR,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(12),
                              ),
                              shadowColor: (_isUserTop || _isPosting)
                                  ? Colors.transparent
                                  : SEEDCOLOR,
                              elevation: 2,

                              padding: EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 10,
                              ),
                            ),

                            onPressed: () async {
                              try {
                                if (!mounted || _isPosting || _isUserTop)
                                  return;
                                setState(() {
                                  _isPosting = true;
                                });
                                await placeBid(
                                  itemId: widget.item.id,
                                  amount: _selectedBidAmount,
                                );
                                if (!mounted) return;
                                setState(() {
                                  _isUserTop = true;
                                  _syncBidInput();
                                });
                              } on APIError catch (_) {
                                if (!mounted) return;
                                setState(() {
                                  _errText = "Not Allowed";
                                });
                              } finally {
                                setState(() {
                                  _isPosting = false;
                                });
                              }
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 6,
                              children: [
                                Icon(Icons.gavel),
                                Text(
                                  (_isPosting)
                                      ? "Sending..."
                                      : (_isUserTop)
                                      ? "You Are At Top"
                                      : "Place Bid Now",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight(600),
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool _dragBegun = false;
          double _dragXpos = 0.0;
          return Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 8, horizontal: 10),
            child: SizedBox(
              height: (widget.owned)
                  ? constraints.maxHeight
                  : constraints.maxHeight - 200,
              child: ListView(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [DownShadow],
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 12,
                        ),
                        child: Row(
                          spacing: 6,
                          children: [
                            Icon(Icons.verified, color: Colors.white),
                            Text(
                              "Authentic Verified",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight(600),
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          await WatchlistStore.toggle(widget.item.id);
                          if (!mounted) return;
                          setState(() {});
                        },
                        child: (widget.owned)
                            ? const SizedBox.shrink()
                            : Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,

                                  boxShadow: [DownShadow],
                                ),
                                padding: EdgeInsets.symmetric(
                                  vertical: 12,
                                  horizontal: 12,
                                ),
                                child: (WatchlistStore.contains(widget.item.id))
                                    ? Icon(Icons.favorite, color: Colors.red)
                                    : Icon(CupertinoIcons.heart),
                              ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: constraints.maxWidth,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [DownShadow],
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    child: Column(
                      children: [
                        GestureDetector(
                          onHorizontalDragStart: (details) {
                            _dragBegun = true;
                            _dragXpos = details.localPosition.dx;
                          },
                          onHorizontalDragEnd: (details) {
                            if (_dragBegun) {
                              (_dragXpos.round() >
                                      details.localPosition.dx.round())
                                  ? {
                                      if (_currentImageIdx <
                                          widget.item.imageFilenames.length - 1)
                                        {
                                          setState(() {
                                            _oldImageIdx = _currentImageIdx;
                                            _currentImageIdx++;
                                          }),
                                        },
                                    }
                                  : {
                                      if (_currentImageIdx > 0)
                                        {
                                          setState(() {
                                            _oldImageIdx = _currentImageIdx;
                                            _currentImageIdx--;
                                          }),
                                        },
                                    };
                              _dragBegun = false;
                            }
                          },
                          child: AnimatedSwitcher(
                            duration: Duration(milliseconds: 300),
                            transitionBuilder: (child, animation) {
                              final position = Tween<Offset>(
                                begin: (_currentImageIdx < _oldImageIdx)
                                    ? Offset(-1, 0)
                                    : Offset(1, 0),
                                end: Offset.zero,
                              ).animate(animation);
                              return SlideTransition(
                                position: position,
                                child: child,
                              );
                            },
                            child: Container(
                              key: ValueKey(_currentImageIdx),

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                  topRight: Radius.circular(8),
                                ),
                              ),
                              clipBehavior: Clip.antiAlias,
                              height: 250,
                              width: constraints.maxWidth,
                              child: Stack(
                                fit: StackFit.expand,
                                alignment: AlignmentGeometry.center,
                                children: [
                                  ImageFiltered(
                                    imageFilter: ImageFilter.blur(
                                      sigmaX: 12,
                                      sigmaY: 12,
                                    ),
                                    child: CachedNetworkImage(
                                      imageUrl:
                                          "${Api.itemImage}${widget.item.imageFilenames[_currentImageIdx]}",
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                      color: Colors.black.withAlpha(50),
                                      colorBlendMode: BlendMode.darken,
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
                                  ),
                                  CachedNetworkImage(
                                    imageUrl:
                                        "${Api.itemImage}${widget.item.imageFilenames[_currentImageIdx]}",
                                    fit: BoxFit.contain,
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
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: SECONDARYCOLOR.withAlpha(190),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [DownShadow],
                              ),
                              padding: EdgeInsets.symmetric(
                                vertical: 4,
                                horizontal: 8,
                              ),
                              child: Row(
                                spacing: 2,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: List.generate(
                                  widget.item.imageFilenames.length,
                                  (index) {
                                    return AnimatedContainer(
                                      width: (_currentImageIdx == index)
                                          ? 10
                                          : 5,
                                      height: 5,
                                      duration: Duration(milliseconds: 300),
                                      curve: Curves.easeInOut,
                                      decoration: BoxDecoration(
                                        color: (_currentImageIdx == index)
                                            ? SEEDCOLOR
                                            : Colors.grey[600],
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: SECONDARYCOLOR.withAlpha(190),

                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [DownShadow],
                              ),
                              padding: EdgeInsets.symmetric(
                                vertical: 2,
                                horizontal: 12,
                              ),
                              child: Text(
                                "${_currentImageIdx + 1}/${widget.item.imageFilenames.length} Photos",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight(550),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: BOXBACKGROUND,
                          boxShadow: [DownShadow],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 16,
                        ),
                        child: Text(
                          widget.item.condition.DisplayName,
                          style: TextStyle(
                            color: SEEDBOLD,
                            fontSize: 14,
                            fontWeight: FontWeight(600),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        widget.item.title,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight(800),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [DownShadow],
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          spacing: 10,
                          children: [
                            Container(
                              decoration: BoxDecoration(shape: BoxShape.circle),
                              clipBehavior: Clip.antiAlias,
                              height: 36,
                              width: 36,
                              child: CachedNetworkImage(
                                imageUrl: "${Api.pfp}/${widget.item.sellerId}",
                                fit: BoxFit.cover,
                                placeholder: (context, url) {
                                  return Icon(Icons.person);
                                },
                              ),
                            ),
                            Text(
                              widget.item.sellerName,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight(600),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: BOXBACKGROUND,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 12,
                          ),
                          child: Text(
                            "Auctioner",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight(550),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [DownShadow],
                    ),
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                    child: Column(
                      spacing: 16,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.red.shade50,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [DownShadow],
                              ),
                              padding: EdgeInsets.symmetric(
                                vertical: 4,
                                horizontal: 12,
                              ),
                              child: Text(
                                "● LIVE AUCTION",
                                style: TextStyle(
                                  color: Colors.red.shade900,
                                  fontSize: 14,
                                  fontWeight: FontWeight(800),
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.red.shade900,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [DownShadow],
                              ),
                              padding: EdgeInsets.symmetric(
                                vertical: 4,
                                horizontal: 12,
                              ),
                              child: Row(
                                spacing: 6,
                                children: [
                                  Icon(
                                    Icons.alarm,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  CountdownText(
                                    endTime: widget.item.endTime,
                                    textStyle: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight(800),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "CURRENT TOP BID",
                                  style: TextStyle(
                                    color: Colors.grey[800],
                                    fontSize: 16,
                                    fontWeight: FontWeight(600),
                                  ),
                                ),
                                Text(
                                  (topBidders.isEmpty)
                                      ? "Loading"
                                      : "Rs. ${prettyAmountI(topBidders[0].currentPrice ?? topBidders[0].amount)}",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight(600),
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "MIN INCREMENT",
                                  textAlign: TextAlign.end,
                                  style: TextStyle(
                                    color: Colors.grey[800],
                                    fontSize: 16,
                                    fontWeight: FontWeight(600),
                                  ),
                                ),
                                Text(
                                  "Rs. ${prettyAmountI(widget.item.incrementAmount)}",
                                  textAlign: TextAlign.end,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight(600),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: BOXBACKGROUND,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [DownShadow],
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 16,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                spacing: 4,
                                children: [
                                  Icon(Icons.gavel, size: 18, color: SEEDCOLOR),
                                  Text(
                                    "$totalBids bids",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                      fontWeight: FontWeight(700),
                                    ),
                                  ),
                                  Text(
                                    "placed",
                                    style: TextStyle(
                                      color: Colors.grey[800],
                                      fontSize: 14,
                                      fontWeight: FontWeight(450),
                                    ),
                                  ),
                                ],
                              ),
                              Text("●"),
                              Row(
                                spacing: 4,
                                children: [
                                  Icon(
                                    Icons.remove_red_eye_outlined,
                                    size: 18,
                                    color: SEEDCOLOR,
                                  ),
                                  Text(
                                    "$totalWatchers",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                      fontWeight: FontWeight(700),
                                    ),
                                  ),
                                  Text(
                                    "live watchers",
                                    style: TextStyle(
                                      color: Colors.grey[800],
                                      fontSize: 14,
                                      fontWeight: FontWeight(450),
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
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        spacing: 8,
                        children: [
                          Icon(Icons.stream, color: SEEDCOLOR, size: 28),
                          Text(
                            "Live Bid Stream",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight(700),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: BOXBACKGROUND,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 2,
                          horizontal: 12,
                        ),
                        child: Text(
                          "Real-time sync",
                          style: TextStyle(
                            color: Colors.grey[800],
                            fontSize: 14,
                            fontWeight: FontWeight(600),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [DownShadow],
                    ),
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 12),
                    child: Column(
                      spacing: 12,
                      children: (_eventLoading)
                          ? [Center(child: Text("Loading..."))]
                          : (topBidders.isNotEmpty)
                          ? List.generate(topBidders.length, (index) {
                              TopBidItem bidder = topBidders[index];
                              return Container(
                                decoration: BoxDecoration(
                                  color: (index == 0)
                                      ? (bidder.userId == Session.current?.id)
                                            ? Colors.green[100]
                                            : Colors.red[100]
                                      : BOXBACKGROUND,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [DownShadow],
                                ),
                                padding: EdgeInsets.symmetric(
                                  vertical: 8,
                                  horizontal: 12,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      spacing: 12,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                          ),
                                          clipBehavior: Clip.antiAlias,
                                          height: 34,
                                          width: 34,
                                          child: CachedNetworkImage(
                                            imageUrl:
                                                "${Api.pfp}/${bidder.userId}",
                                            fit: BoxFit.cover,
                                            placeholder: ((context, url) {
                                              return Icon(Icons.person_2);
                                            }),
                                            errorWidget: (context, url, error) {
                                              return Icon(Icons.person_2);
                                            },
                                          ),
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              spacing: 8,
                                              children: [
                                                Text(
                                                  getDisplayName(
                                                    bidder.fullName,
                                                  ),
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 16,
                                                    fontWeight: FontWeight(600),
                                                  ),
                                                ),
                                                (index == 0)
                                                    ? Container(
                                                        decoration: BoxDecoration(
                                                          color:
                                                              (bidder.userId ==
                                                                  Session
                                                                      .current
                                                                      ?.id)
                                                              ? Colors
                                                                    .green[800]
                                                              : Colors.red[800],
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                        ),
                                                        padding:
                                                            EdgeInsets.symmetric(
                                                              vertical: 2,
                                                              horizontal: 8,
                                                            ),
                                                        child: Text(
                                                          "Highest Bidder",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight(600),
                                                          ),
                                                        ),
                                                      )
                                                    : const SizedBox.shrink(),
                                              ],
                                            ),
                                            Text(
                                              prettyTimesAgo(bidder.createdAt),
                                              style: TextStyle(
                                                color: Colors.grey[800],
                                                fontSize: 12,
                                                fontWeight: FontWeight(450),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    Text(
                                      "Rs. ${prettyAmountI(bidder.amount)}",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight(650),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList()
                          : [
                              Center(
                                child: Text(
                                  "No bids made yet...",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight(600),
                                  ),
                                ),
                              ),
                            ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  Text(
                    "Description",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight(550)),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [DownShadow],
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                    child: Text(
                      widget.item.desc ?? "Description Not Inserted",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight(400),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  (widget.owned)
                      ? SizedBox(
                          width: constraints.maxWidth,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Reserve Amount",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight(550),
                                ),
                                textAlign: TextAlign.start,
                              ),
                              const SizedBox(height: 6),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [DownShadow],
                                ),
                                width: constraints.maxWidth,
                                padding: EdgeInsets.symmetric(
                                  vertical: 12,
                                  horizontal: 20,
                                ),
                                child: Text(
                                  "Rs. ${prettyAmountI(widget.reserveAmount ?? 0)}",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight(600),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                            ],
                          ),
                        )
                      : const SizedBox.shrink(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
