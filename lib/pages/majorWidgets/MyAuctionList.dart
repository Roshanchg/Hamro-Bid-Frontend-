import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/cards/MyAuctionCard.dart';
import 'package:material_ui/material_ui.dart';

class MyAuctionList extends StatefulWidget {
  final double height;
  const MyAuctionList({super.key, required this.height});
  @override
  State<StatefulWidget> createState() {
    return _MyAuctionListState();
  }
}

class _MyAuctionListState extends State<MyAuctionList> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.transparent),
      height: widget.height,
      child: ListView.builder(
        itemCount: 4,
        itemBuilder: (context, index) {
          return Column(
            children: [
              MyAuctionCard(
                name: "Bajaj Ns 125",
                img: "",
                condition: "Good",
                startingPrice: 125_000,
                topBid: 185_000,
                finished: false,
              ),
              const SizedBox(height: 10),
            ],
          );
        },
      ),
    );
  }
}
