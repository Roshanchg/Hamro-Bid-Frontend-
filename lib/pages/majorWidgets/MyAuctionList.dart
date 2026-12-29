import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/cards/MyAuctionCard.dart';
import 'package:hamro_bid/classes/Items.dart';
import 'package:hamro_bid/enums/Conditions.dart';
import 'package:material_ui/material_ui.dart';

class MyAuctionList extends StatefulWidget {
  final double height;
  final List<OwnedItems> data;
  MyAuctionList({super.key, required this.height, required this.data});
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
      child: (widget.data.isEmpty)
          ? Center(child: Text("No Active Listing"))
          : ListView.builder(
              itemCount: widget.data.length,
              itemBuilder: (context, index) {
                var item = widget.data[index];
                return Column(
                  children: [
                    MyAuctionCard(
                      id: item.id,
                      name: item.title,
                      img: item.imageFilenames[0],
                      condition: item.condition.DisplayName,
                      startingPrice: item.startingBid,
                      topBid: item.currentPrice ?? 0,
                      finished: false,
                      endtime: item.endTime,
                      reserveAmount: item.reserveBid,
                    ),
                    const SizedBox(height: 10),
                  ],
                );
              },
            ),
    );
  }
}
