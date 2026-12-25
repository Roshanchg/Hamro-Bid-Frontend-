import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/cards/MyBidsCard.dart';
import 'package:hamro_bid/classes/Items.dart';
import 'package:hamro_bid/enums/Conditions.dart';
import 'package:hamro_bid/shared/usefulFunctions.dart';
import 'package:material_ui/material_ui.dart';

class ActiveBidsList extends StatefulWidget {
  final double height;
  List<ActiveBidItem> data = [];
  ActiveBidsList({super.key, required this.height, required this.data});
  @override
  State<StatefulWidget> createState() {
    return _ActiveBidsListState();
  }
}

class _ActiveBidsListState extends State<ActiveBidsList> {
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
          ? Center(child: Text("No Active Bidding "))
          : ListView.builder(
              itemCount: widget.data.length,
              itemBuilder: (context, index) {
                var item = widget.data[index];
                return Column(
                  children: [
                    MyBidsCard(
                      id: item.id,
                      name: item.title,
                      img: item.imageFilenames[0],
                      condition: item.condition.DisplayName,
                      yourBid: item.myTopBid,
                      topBid:
                          item.currentPrice ??
                          item.startingBid - item.incrementAmount,
                      bidIncrement: item.incrementAmount,
                      endtime: item.endTime,
                    ),
                    const SizedBox(height: 10),
                  ],
                );
              },
            ),
    );
  }
}
