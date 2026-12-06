import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/cards/MyBidsCard.dart';
import 'package:material_ui/material_ui.dart';

class ActiveBidsList extends StatefulWidget {
  final double height;
  const ActiveBidsList({super.key, required this.height});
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
      child: ListView.builder(
        itemCount: 4,
        itemBuilder: (context, index) {
          return Column(
            children: [
              MyBidsCard(
                name: "Bajaj Ns 125",
                img: "",
                condition: "Good",
                yourBid: 180000,
                topBid: 185_000,
                bidIncrement: 10_000,
              ),
              const SizedBox(height: 10),
            ],
          );
        },
      ),
    );
  }
}
