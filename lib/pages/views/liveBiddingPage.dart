import 'dart:developer';
import 'dart:ui';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:hamro_bid/shared/usefulFunctions.dart';
import 'package:material_ui/material_ui.dart';

class LiveBiddingPage extends StatefulWidget {
  const LiveBiddingPage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _LiveBiddingPageState();
  }
}

class _LiveBiddingPageState extends State<LiveBiddingPage> {
  final TextEditingController _newBidCtlr = TextEditingController();
  int _totalImages = 5;
  int _currentImageIdx = 0;
  int _oldImageIdx = 0;
  int _selectedBidAmount = 0;

  final List<String> images = [
    "assets/images/air_jordan_1_img.jpg",
    "assets/images/bike_img.jpg",
    "assets/images/canon_eos_img.jpg",
    "assets/images/iphone_img.jpg",
    "assets/images/macbook_img.jpg",
    "assets/images/ps5_img.jpg",
  ];

  List<Record> topBidders = [
    (name: "Roshan Chaulagain", seconds: 10, amount: 175000),
    (name: "Yashraj Shrestha", seconds: 30, amount: 70000),
    (name: "Jeshik Neupane", seconds: 60, amount: 65000),
    (name: "Roshan Chaulagain", seconds: 120, amount: 60000),
    (name: "Rishav Dhakal", seconds: 180, amount: 55000),
  ];
  @override
  void initState() {
    super.initState();
    _selectedBidAmount = 25000;
    _newBidCtlr.text = _selectedBidAmount.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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

      bottomSheet: SafeArea(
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
                    onPressed: () {},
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
                    onPressed: () {},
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
                    onPressed: () {},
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
                              keyboardType: TextInputType.numberWithOptions(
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
                        backgroundColor: SEEDCOLOR,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12),
                        ),
                        shadowColor: SEEDCOLOR,
                        elevation: 2,

                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 10,
                        ),
                      ),

                      onPressed: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 6,
                        children: [
                          Icon(Icons.gavel),
                          Text(
                            "Place Bid Now",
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
              height: constraints.maxHeight - 200,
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
                        onTap: () {},
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,

                            boxShadow: [DownShadow],
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 12,
                          ),
                          child: Icon(CupertinoIcons.heart),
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
                            log("Start");
                            _dragBegun = true;
                            _dragXpos = details.localPosition.dx;
                            log("drag begun:$_dragXpos");
                          },
                          onHorizontalDragEnd: (details) {
                            log("End");
                            if (_dragBegun) {
                              (_dragXpos.round() >
                                      details.localPosition.dx.round())
                                  ? {
                                      if (_currentImageIdx < _totalImages - 1)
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
                                    child: Image.asset(
                                      images[_currentImageIdx],
                                      fit: BoxFit.cover,
                                      color: Colors.black.withAlpha(50),
                                      colorBlendMode: BlendMode.darken,
                                    ),
                                  ),
                                  Image.asset(
                                    images[_currentImageIdx],
                                    fit: BoxFit.contain,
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
                                children: List.generate(_totalImages, (index) {
                                  return AnimatedContainer(
                                    width: (_currentImageIdx == index) ? 10 : 5,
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
                                }),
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
                                "${_currentImageIdx + 1}/${_totalImages} Photos",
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
                          "Mint Condition",
                          style: TextStyle(
                            color: SEEDBOLD,
                            fontSize: 14,
                            fontWeight: FontWeight(600),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Bajaj Pulsar NS 125, Blue, brand new",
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
                              child: Image.asset(
                                "assets/images/logo.png",
                                fit: BoxFit.cover,
                              ),
                            ),
                            Text(
                              "Roshan Chaulagain",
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
                                  Text(
                                    "02:03",
                                    style: TextStyle(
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
                                  "Rs. 75,000",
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
                                  "Rs. 5,000",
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
                                    "12 bids",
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
                                    "14",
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
                      children: (topBidders.length > 0)
                          ? List.generate(topBidders.length, (index) {
                              dynamic _bidder = topBidders[index];
                              return Container(
                                decoration: BoxDecoration(
                                  color: (index == 0)
                                      ? (true)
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
                                          child: Image.asset(
                                            "assets/images/logo.png",
                                            fit: BoxFit.cover,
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
                                                  getDisplayName(_bidder.name),
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 16,
                                                    fontWeight: FontWeight(600),
                                                  ),
                                                ),
                                                (index == 0)
                                                    ? Container(
                                                        decoration: BoxDecoration(
                                                          color: (true)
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
                                              (_bidder.seconds >= 60)
                                                  ? "${(_bidder.seconds / 60).round()}m ago"
                                                  : "${_bidder.seconds}s ago",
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
                                      "Rs. ${prettyAmountI(_bidder.amount)}",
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
                      "Battery health 89%, pristine condition, original box, bill from Tamrakar Complex, charging cable included. 3 days testing warranty. Phone has been kept in a Spigen armor case with screen protector since day one. No dents or micro-scratches on camera lenses.",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight(400),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
