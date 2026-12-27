import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/cards/WonAndLostCard.dart';
import 'package:hamro_bid/classes/Items.dart';
import 'package:hamro_bid/enums/Conditions.dart';
import 'package:material_ui/material_ui.dart';

class LostBidsList extends StatefulWidget {
  final double height;
  final List<ActiveBidItem> data;
  LostBidsList({super.key, required this.height, required this.data});
  @override
  State<StatefulWidget> createState() {
    return _LostBidsListState();
  }
}

class _LostBidsListState extends State<LostBidsList> {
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
          ? const Center(child: Text("None Found"))
          : ListView.builder(
              itemCount: widget.data.length,
              itemBuilder: (context, index) {
                var item = widget.data[index];
                return Column(
                  children: [
                    WonAndLostCard(
                      id: item.id,
                      name: item.title,
                      img: item.imageFilenames[0],
                      condition: item.condition.DisplayName,
                      yourBid: item.myTopBid,
                      topBid: item.currentPrice!,
                      endTime: item.endTime,
                    ),
                    const SizedBox(height: 10),
                  ],
                );
              },
            ),
    );
  }
}
