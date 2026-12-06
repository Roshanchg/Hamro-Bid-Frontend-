import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:material_ui/material_ui.dart';

class MyBidsCard extends StatefulWidget {
  final String name;
  final String img;
  final String condition;
  final double yourBid;
  final double topBid;
  final double bidIncrement;
  final bool finished;
  const MyBidsCard({
    super.key,
    required this.name,
    required this.img,
    required this.condition,
    required this.yourBid,
    required this.topBid,
    required this.bidIncrement,
    this.finished = false,
  });
  @override
  State<StatefulWidget> createState() {
    return _MyBidsCard();
  }
}

class _MyBidsCard extends State<MyBidsCard> {
  @override
  void initState() {
    super.initState();
  }

  bool _isWinning() {
    return (widget.yourBid >= widget.topBid);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: BoxBorder.fromLTRB(
          top: BorderSide(
            color: (_isWinning()) ? Colors.green : Colors.red,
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
                            color: (_isWinning())
                                ? Colors.green[100]
                                : Colors.red[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: (_isWinning())
                              ? Text(
                                  "● Winning",
                                  style: TextStyle(
                                    color: Colors.green[900],
                                    fontWeight: FontWeight(650),
                                  ),
                                )
                              : Text(
                                  "● OutBid",
                                  style: TextStyle(
                                    color: Colors.red[900],
                                    fontWeight: FontWeight(650),
                                  ),
                                ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.red[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 8),

                          child: Row(
                            spacing: 4,
                            children: [
                              Icon(
                                Icons.alarm,
                                size: 16,
                                color: Colors.red[900],
                              ),
                              Text(
                                "0h 20m ",
                                style: TextStyle(
                                  color: Colors.red[900],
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
                        color: (_isWinning())
                            ? BOXBACKGROUND
                            : Colors.red.shade50,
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
                                "Your Bid",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  color: Colors.grey[700],
                                  fontWeight: FontWeight(650),
                                ),
                              ),
                              Text(
                                "Rs. ${widget.yourBid}",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  color: (_isWinning())
                                      ? Colors.green[800]
                                      : Colors.grey[850],
                                  fontWeight: FontWeight(750),
                                  fontSize: 16,
                                  decoration: (_isWinning())
                                      ? TextDecoration.none
                                      : TextDecoration.lineThrough,
                                  decorationColor: Colors.grey[850],
                                  decorationThickness: 2,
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
                                  color: (_isWinning())
                                      ? Colors.grey[700]
                                      : Colors.red[900],
                                  fontWeight: FontWeight(650),
                                ),
                              ),
                              Text(
                                "Rs. ${widget.topBid}",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  color: (_isWinning())
                                      ? Colors.grey[850]
                                      : Colors.red[900],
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
              backgroundColor: (_isWinning()) ? BOXBACKGROUND : SEEDCOLOR,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 1,
              shadowColor: (_isWinning()) ? Colors.grey[100] : SEEDCOLOR,
            ),
            onPressed: () {},
            child: (_isWinning())
                ? Row(
                    spacing: 8,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.remove_red_eye, color: Colors.black),
                      Text(
                        "View Auction",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight(600),
                        ),
                      ),
                    ],
                  )
                : Row(
                    spacing: 8,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.gavel, color: Colors.white),
                      Text(
                        "Bid Again. Rs. ${widget.bidIncrement}",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight(800),
                          fontSize: 16,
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
