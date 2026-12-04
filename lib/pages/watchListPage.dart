import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/classes/Items.dart';
import 'package:hamro_bid/classes/User.dart';
import 'package:hamro_bid/enums/Filters.dart';
import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:material_ui/material_ui.dart';

class WatchListPage extends StatefulWidget {
  const WatchListPage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _WatchListPageState();
  }
}

class _WatchListPageState extends State<WatchListPage> {
  final DropdownMenuItem _item1 = DropdownMenuItem(
    value: 0,
    child: Row(
      spacing: 6,
      children: [Icon(Icons.trending_up), Text("Ending Soonest")],
    ),
  );
  final DropdownMenuItem _item2 = DropdownMenuItem(
    value: 1,
    child: Row(
      spacing: 6,
      children: [Icon(Icons.trending_down), Text("Ending Furthest")],
    ),
  );
  final List<DropdownMenuItem> _filterOptions = [];
  int _selectedFilter = 0;
  List<Items> _wishedItems = [];
  @override
  void initState() {
    super.initState();
    _filterOptions.addAll([_item1, _item2]);
    _fillItems();
  }

  void _fillItems() {
    Items item = Items(
      User.instance,
      "",
      "Bajaj Pulsar 220",
      "A branc new bike from nepal",
      "Good",
      1_000_000,
      2_000_000,
      10_000,
      60,
      FILTERS.BIKES,
    );
    _wishedItems.add(item);
    _wishedItems.add(item);
    _wishedItems.add(item);
    _wishedItems.add(item);
    _wishedItems.add(item);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      child: Column(
        spacing: 8,
        children: [
          Container(
            height: 50,
            decoration: BoxDecoration(color: Colors.transparent),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(children: [Text("4 items")]),
                Container(
                  height: 32,
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: BOXBACKGROUND,
                    boxShadow: [DownShadow],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: DropdownButton<dynamic>(
                    items: _filterOptions,
                    value: _selectedFilter,
                    onChanged: (value) {
                      _selectedFilter = value;
                      setState(() {});
                    },
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: context.widthOfPercentage(100),
            height:
                MediaQuery.sizeOf(context).height -
                MediaQuery.paddingOf(context).top -
                MediaQuery.paddingOf(context).bottom -
                270,
            child: ListView.builder(
              itemCount: _wishedItems.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [_buildCard(index), const SizedBox(height: 18)],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(int index) {
    return Container(
      width: context.widthOfPercentage(100),
      height: 360,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [DownShadow],
      ),
      child: Column(
        children: [
          Container(
            height: 215,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                Image.asset(
                  "assets/images/bike_img.jpg",
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: BoxDecoration(),
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 2,
                          horizontal: 12,
                        ),
                        child: Text(
                          "● LIVE",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight(650),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            alignment: AlignmentGeometry.center,
                            padding: EdgeInsets.symmetric(
                              vertical: 2,
                              horizontal: 12,
                            ),
                            decoration: BoxDecoration(
                              color: SECONDARYCOLOR,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.timer_outlined,
                                  color: SEEDCOLOR,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "Ends in ",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight(550),
                                  ),
                                ),
                                Text(
                                  "${1}m ${20}s",
                                  style: TextStyle(
                                    color: Colors.orange[200],
                                    fontWeight: FontWeight(650),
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
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: EdgeInsets.symmetric(vertical: 0, horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Bajaj Pulsar NS 125",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight(650),
                      ),
                    ),
                    Text(
                      "${180}k km  •  Mint Condition",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight(450),
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
                IconButton(
                  style: TextButton.styleFrom(backgroundColor: BOXBACKGROUND),
                  onPressed: () {},
                  icon: Icon(CupertinoIcons.heart_fill, color: Colors.red),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 7, horizontal: 16),
                decoration: BoxDecoration(
                  color: BOXBACKGROUND,
                  boxShadow: [DownShadow],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "CURRENT HIGHEST",
                          style: TextStyle(
                            fontWeight: FontWeight(650),
                            color: Colors.grey[800],
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          "Rs. 1,80,000",
                          style: TextStyle(
                            fontWeight: FontWeight(1000),
                            fontSize: 24,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: SEEDCOLOR,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: SEEDCOLOR,
                            offset: Offset.fromDirection(1.5, 2),
                            blurRadius: 2,
                          ),
                        ],
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 4),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Row(
                          children: [
                            Icon(Icons.gavel, color: Colors.white, size: 20),
                            Text(
                              "  Place Bid",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight(750),
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
