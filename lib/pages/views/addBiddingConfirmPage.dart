import 'dart:developer';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/classes/ItemDraft.dart';
import 'package:hamro_bid/enums/Conditions.dart';
import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:hamro_bid/pages/rootPage.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/network/addItem.dart';
import 'package:hamro_bid/services/network/errors/APIError.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:hamro_bid/shared/usefulFunctions.dart';
import 'package:material_ui/material_ui.dart';

class AddBiddingConfirmPage extends StatefulWidget {
  final ItemDraft item;
  const AddBiddingConfirmPage({super.key, required this.item});
  @override
  State<StatefulWidget> createState() {
    return _AddBiddingConfirmPageState();
  }
}

class _AddBiddingConfirmPageState extends State<AddBiddingConfirmPage> {
  bool _submitting = false;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleTextStyle: TextStyle(fontSize: 14, color: Colors.black),
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Auction Setup",
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight(650),
                color: Colors.orange[900],
              ),
            ),
            Text(
              "Step 2 of 2: Item Confirmation",
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight(600),
                color: Colors.black,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: () {
              if (!mounted) return;
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            child: const Text(
              "Cancel",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight(550),
                color: Colors.blueGrey,
              ),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          double smallWidth = constraints.maxWidth - 290;
          return Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
            child: ListView(
              children: [
                const SizedBox(height: 10),
                Column(
                  spacing: 2,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          spacing: 6,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: SEEDCOLOR,
                                shape: BoxShape.circle,
                              ),
                              padding: EdgeInsets.all(8),
                              child: Text(
                                "2",
                                style: TextStyle(color: Colors.white),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            Text(
                              "Review & Launch",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight(550),
                              ),
                            ),
                          ],
                        ),
                        Text("Step 2 of 2", style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    LinearProgressIndicator(
                      value: 1,
                      minHeight: 6,
                      color: SEEDCOLOR,
                      borderRadius: BorderRadius.circular(4),
                      backgroundColor: BOXBACKGROUND,
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [DownShadow],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    spacing: 10,
                    children: [
                      Container(
                        decoration: BoxDecoration(color: BOXBACKGROUND),
                        padding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 16,
                        ),

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              spacing: 8,
                              children: [
                                Icon(
                                  Icons.remove_red_eye_outlined,
                                  color: Colors.grey[800],
                                ),
                                Text(
                                  "Live Preview",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[800],
                                    fontWeight: FontWeight(550),
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: SEEDBG,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: EdgeInsets.symmetric(
                                vertical: 2,
                                horizontal: 10,
                              ),
                              child: Text(
                                "Bidders see this",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: SEEDBOLD,
                                  fontWeight: FontWeight(550),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 16,
                        ),
                        child: Row(
                          spacing: 16,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              clipBehavior: Clip.antiAlias,
                              width: smallWidth,
                              height: smallWidth * 1,
                              child: Image.file(
                                File(widget.item.imagePaths[0]),
                                fit: BoxFit.cover,
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  spacing: 4,
                                  children: [
                                    Icon(
                                      Icons.verified_user_rounded,
                                      color: Colors.green[800],
                                      size: 18,
                                    ),
                                    Text(
                                      "Authentic Verified",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.green[900],
                                        fontWeight: FontWeight(650),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  widget.item.title,
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.black,
                                    fontWeight: FontWeight(550),
                                  ),
                                ),
                                Text(
                                  widget.item.condition.DisplayName,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[800],
                                    fontWeight: FontWeight(450),
                                  ),
                                ),
                                const SizedBox(height: 8),

                                Container(
                                  decoration: BoxDecoration(
                                    color: BOXBACKGROUND,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: 2,
                                    horizontal: 8,
                                  ),
                                  child: Row(
                                    spacing: 4,
                                    children: [
                                      Container(
                                        width: 24,
                                        height: 24,
                                        clipBehavior: Clip.antiAlias,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                        ),
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              "${Api.pfp}/${Session.current?.id}",
                                          fit: BoxFit.cover,
                                          height: 10,
                                          width: 10,
                                          placeholder: (context, url) {
                                            return const Icon(Icons.person);
                                          },
                                          errorListener: (value) {
                                            log(value.toString());
                                          },
                                          errorWidget: (context, url, error) {
                                            return const Icon(Icons.person);
                                          },
                                        ),
                                      ),
                                      Text(
                                        "${Session.current?.name}",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.black,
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
                      Container(
                        decoration: BoxDecoration(color: BOXBACKGROUND),
                        padding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 16,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Starting Bid",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[800],
                                    fontWeight: FontWeight(550),
                                  ),
                                ),
                                Text(
                                  "Rs. ${prettyAmountI(widget.item.startingBid)}",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight(550),
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,

                              children: [
                                Text(
                                  "Bid Increment",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[800],
                                    fontWeight: FontWeight(550),
                                  ),
                                ),
                                Text(
                                  "Rs. ${widget.item.incrementAmount}",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight(550),
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,

                              children: [
                                Text(
                                  "Duration",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[800],
                                    fontWeight: FontWeight(550),
                                  ),
                                ),
                                Text(
                                  (widget.item.durationMins >= 60)
                                      ? "${(widget.item.durationMins / 60).toInt()} hours"
                                      : "${widget.item.durationMins} mins",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight(550),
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

                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [DownShadow],
                  ),
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  child: Column(
                    spacing: 12,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Starting Bid",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontWeight: FontWeight(550),
                            ),
                          ),
                          Text(
                            "Rs. ${prettyAmountI(widget.item.startingBid)}",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontWeight: FontWeight(550),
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
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "Reserve Price ",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                        fontWeight: FontWeight(550),
                                      ),
                                    ),
                                    Text(
                                      "(Secret)",

                                      style: TextStyle(
                                        fontSize: 14,
                                        color: SEEDBOLD,
                                        fontWeight: FontWeight(550),
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  "Items won't sell below this mark",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight(400),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              "Rs. ${prettyAmountI(widget.item.reserveBid)}",
                              style: TextStyle(
                                fontSize: 16,
                                color: SEEDBOLD,
                                fontWeight: FontWeight(550),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Min. Bid Increment",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontWeight: FontWeight(550),
                            ),
                          ),
                          Text(
                            "Rs. ${prettyAmountI(widget.item.incrementAmount)}",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontWeight: FontWeight(550),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.red[50],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 12,
                        ),
                        child: Row(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.warning_amber_outlined,
                              color: Colors.red[900],
                            ),
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.red[900],
                                  ),
                                  children: [
                                    TextSpan(
                                      text: "Irrevocable Auction: ",
                                      style: TextStyle(
                                        fontWeight: FontWeight(600),
                                      ),
                                    ),
                                    TextSpan(
                                      text: "Once the countdown begins, starting price and reserve cannot be adjusted or terminated while bids are active.",
                                      style: TextStyle(),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                TextButton(
                  onPressed: () async {
                    if (_submitting) return;
                    if (!mounted) return;
                    setState(() {
                      _submitting = true;
                    });
                    try {
                      await createItem(
                        title: widget.item.title,
                        description: widget.item.description,
                        condition: widget.item.condition,
                        category: widget.item.category,
                        endTime: widget.item.endTime,
                        startingBid: widget.item.startingBid,
                        reserveBid: widget.item.reserveBid,
                        incrementAmount: widget.item.incrementAmount,
                        imagePaths: widget.item.imagePaths,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Successfully Started an Auction"),
                        ),
                      );

                      if (!mounted) return;
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => RootPage()),
                      );
                    } on APIError catch (e) {
                      if (!mounted) return;
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text(e.msg)));
                      log(e.extra ?? "");
                    } catch (e) {
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Something went wrong")),
                      );
                    } finally {
                      if (mounted) {
                        setState(() {
                          _submitting = false;
                        });
                      }
                    }
                  },
                  style: TextButton.styleFrom(
                    alignment: Alignment.center,
                    backgroundColor: (_submitting) ? Colors.grey : SEEDCOLOR,
                    foregroundColor: Colors.white,
                    elevation: 2,
                    shadowColor: SEEDCOLOR,

                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight(550),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 6,
                    children: [
                      Icon(Icons.rocket_launch),
                      Text("Start Live Auction"),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
