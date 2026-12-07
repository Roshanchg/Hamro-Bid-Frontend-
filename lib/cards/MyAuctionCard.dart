import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:material_ui/material_ui.dart';

class MyAuctionCard extends StatefulWidget {
  final String name;
  final String img;
  final String condition;
  final double startingPrice;
  final double topBid;
  final bool finished;
  const MyAuctionCard({
    super.key,
    required this.name,
    required this.img,
    required this.condition,
    required this.startingPrice,
    required this.topBid,
    required this.finished,
  });
  @override
  State<StatefulWidget> createState() {
    return _MyAuctionCardState();
  }
}

class _MyAuctionCardState extends State<MyAuctionCard> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: BoxBorder.fromLTRB(
          top: BorderSide(
            color: (widget.finished) ? Colors.green : SEEDCOLOR,
            width: 4,
          ),
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [DownShadow],
      ),
      padding: EdgeInsets.all(10),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Image.asset(
                  "assets/images/bike_img.jpg",
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: (widget.finished)
                                ? Colors.green[100]
                                : Colors.red[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: (widget.finished)
                              ? Text(
                                  "● Sold",
                                  style: TextStyle(
                                    color: Colors.green[900],
                                    fontWeight: FontWeight(650),
                                  ),
                                )
                              : Text(
                                  "● Live",
                                  style: TextStyle(
                                    color: Colors.red[900],
                                    fontWeight: FontWeight(650),
                                  ),
                                ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: BOXBACKGROUND,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 8),

                          child: Row(
                            spacing: 4,
                            children: [
                              Icon(
                                Icons.alarm,
                                size: 16,
                                color: Colors.grey[850],
                              ),
                              (widget.finished)
                                  ? Text(
                                      "Closed 7 Dec ",
                                      style: TextStyle(
                                        color: Colors.grey[850],
                                        fontWeight: FontWeight(650),
                                      ),
                                    )
                                  : Text(
                                      "0h 20m ",
                                      style: TextStyle(
                                        color: Colors.grey[850],
                                        fontWeight: FontWeight(650),
                                      ),
                                    ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.name,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight(750),
                      ),
                    ),
                    Text(
                      "${widget.condition} Condition",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight(450),
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      decoration: BoxDecoration(
                        color: BOXBACKGROUND,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Starting Pice",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  color: Colors.grey[700],
                                  fontWeight: FontWeight(650),
                                ),
                              ),
                              Text(
                                "Rs. ${widget.startingPrice}",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  color: Colors.grey[850],
                                  fontWeight: FontWeight(750),
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                "Current Top ",
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  color: Colors.grey[700],
                                  fontWeight: FontWeight(650),
                                ),
                              ),
                              Text(
                                "Rs. ${widget.topBid}",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  color: (widget.finished)
                                      ? Colors.green[900]
                                      : Colors.black,
                                  fontWeight: FontWeight(750),
                                  fontSize: 16,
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
            ],
          ),
          const SizedBox(height: 8),
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: BOXBACKGROUND,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 1,
              shadowColor: Colors.grey[100],
            ),
            onPressed: () {},
            child: Row(
              spacing: 8,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.remove_red_eye, color: Colors.black),
                Text(
                  "View Listing",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight(600),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
