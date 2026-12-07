import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/cards/WonAndLostCard.dart';
import 'package:material_ui/material_ui.dart';

class WonBidsList extends StatefulWidget {
  final double height;
  const WonBidsList({super.key, required this.height});
  @override
  State<StatefulWidget> createState() {
    return _WonBidsListState();
  }
}

class _WonBidsListState extends State<WonBidsList> {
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
                topBid: 180_000,
              ),
              const SizedBox(height: 10),
            ],
          );
        },
      ),
    );
  }
}
