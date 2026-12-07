import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/cards/WonAndLostCard.dart';
import 'package:material_ui/material_ui.dart';

class LostBidsList extends StatefulWidget {
  final double height;
  const LostBidsList({super.key, required this.height});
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
      child: ListView.builder(
        itemCount: 4,
        itemBuilder: (context, index) {
          return Column(
            children: [
              WonAndLostCard(
                name: "Bajaj Ns 125",
                img: "",
                condition: "Good",
                yourBid: 180000,
                topBid: 185_000,
              ),
              const SizedBox(height: 10),
            ],
          );
        },
      ),
    );
  }
}
