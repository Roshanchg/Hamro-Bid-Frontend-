import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/classes/Items.dart';
import 'package:hamro_bid/classes/User.dart';
import 'package:hamro_bid/enums/Filters.dart';
import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchTextCtlr = TextEditingController();
  int _selectedFilterIdx = 0;
  final bool _isLoading = false;
  final List<Items> _currentItems = [];

  @override
  void initState() {
    super.initState();
    _getCurrentListing();
  }

  void _onFilterSelect(int idx) {
    setState(() {
      _selectedFilterIdx = idx;
    });
  }

  void _getCurrentListing() {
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
    _currentItems.add(item);
    _currentItems.add(item);
    _currentItems.add(item);
    _currentItems.add(item);
    _currentItems.add(item);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 0,
      children: [
        SizedBox(
          width: context.widthOfPercentage(90),
          height: 50,
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  autofocus: false,
                  decoration: InputDecoration(icon: const Icon(Icons.search)),
                  controller: _searchTextCtlr,
                ),
              ),
              IconButton(onPressed: () {}, icon: const Icon(Icons.tune)),
            ],
          ),
        ),
        SizedBox(
          width: context.widthOfPercentage(94),
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: FILTERS.values.length,
            itemBuilder: ((context, index) {
              final FILTERS filter = FILTERS.values.elementAt(index);
              return _getFilterButtons(
                index,
                filter.DisplayIcon,
                filter.DisplayName,
                index == _selectedFilterIdx ? true : false,
                _onFilterSelect,
              );
            }),
          ),
        ),
        SizedBox(
          width: context.widthOfPercentage(96),
          height:
              MediaQuery.sizeOf(context).height -
              MediaQuery.paddingOf(context).top -
              MediaQuery.paddingOf(context).bottom -
              100 -
              250,
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _currentItems.isEmpty
              ? const Center(child: Text("No Current Listing"))
              : ListView.builder(
                  scrollDirection: Axis.vertical,
                  physics: AlwaysScrollableScrollPhysics(),
                  itemCount: _currentItems.length,
                  itemBuilder: ((context, index) {
                    Items item = _currentItems[index];
                    return Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(color: Colors.grey),
                          child: Column(
                            children: [
                              Container(child: Text("Live")),
                              Text(item.name!),
                              Text(item.desc!),
                              Text(item.category!.toString()),
                              Text(item.startAmount!.toString()),
                              Text(item.incrementAmount!.toString()),
                              Text("img: ${item.img!}"),
                            ],
                          ),
                        ),
                        SizedBox(height: 18),
                      ],
                    );
                  }),
                ),
        ),
      ],
    );
  }
}

Widget _getFilterButtons(
  int idx,
  IconData iconData,
  String text,
  bool isSelected,
  void Function(int) onTap,
) {
  return IconButton(
    highlightColor: Colors.transparent,
    splashColor: Colors.transparent,
    onPressed: () {
      onTap(idx);
    },
    icon: Container(
      decoration: BoxDecoration(
        color: isSelected ? SEEDCOLOR : BOXBACKGROUND,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: Row(
        spacing: 12,
        children: [
          Icon(
            iconData,
            color: isSelected ? Colors.white : Colors.black,
            size: 18,
          ),
          Text(
            text,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: FontWeight(550),
            ),
          ),
        ],
      ),
    ),
  );
}
