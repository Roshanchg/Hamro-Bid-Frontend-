import 'dart:async';
import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/classes/Items.dart';
import 'package:hamro_bid/enums/Categories.dart';
import 'package:hamro_bid/enums/Conditions.dart';
import 'package:hamro_bid/enums/Filters.dart';
import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:hamro_bid/pages/loginPage.dart';
import 'package:hamro_bid/pages/majorWidgets/CountDownText.dart';
import 'package:hamro_bid/pages/navigation.dart';
import 'package:hamro_bid/pages/views/liveBiddingPage.dart';
import 'package:hamro_bid/services/network/WatchListStore.dart';
import 'package:hamro_bid/services/network/getBiddableItems.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:hamro_bid/shared/usefulFunctions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:staggered_grid_view/flutter_staggered_grid_view.dart';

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
  bool _isLoading = true;
  List<PublicItems> _currentItems = [];
  Timer? _debounce;
  String? searchq;

  @override
  void initState() {
    super.initState();
    rootRefresh.addListener(_onHandleRefresh);
    _getCurrentListing(null);
  }

  @override
  void dispose() {
    rootRefresh.removeListener(_onHandleRefresh);
    _searchTextCtlr.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      _search(value.trim());
    });
  }

  Future<void> _search(String q) async {
    if (!mounted) return;
    setState(() {
      searchq = q;
      _isLoading = true;
    });
    if (q.isEmpty) {
      if (!mounted) return;
      setState(() {
        searchq = null;
      });
    }
    await _getCurrentListing(
      FILTERS.values.elementAt(_selectedFilterIdx).ToCat,
    );
  }

  void _onHandleRefresh() async {
    if (!mounted) return;
    if (rootRefresh.value) _getCurrentListing(null);
    rootRefresh.value = false;
  }

  void _onFilterSelect(int idx) {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _selectedFilterIdx = idx;
    });
    _getCurrentListing(FILTERS.values.elementAt(_selectedFilterIdx).ToCat);
  }

  Future<void> _getCurrentListing(CATEGORIES? cat) async {
    try {
      String? catstr;
      if (cat == null) {
        catstr = null;
      } else {
        catstr = cat.name;
      }
      _currentItems = await getBiddableItems(cat: catstr, q: searchq);
      await WatchlistStore.load();
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      log(e.toString());
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    }
    if (!mounted) return;
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 0,
      children: [
        const SizedBox(height: 10),
        Container(
          width: context.widthOfPercentage(90),
          height: 48,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: BOXBACKGROUND,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [DownShadow],
                  ),
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                  child: TextField(
                    autofocus: false,

                    decoration: InputDecoration(
                      icon: const Icon(Icons.search),
                      hintText: "Search name or title",
                      border: InputBorder.none,
                    ),
                    controller: _searchTextCtlr,
                    onChanged: (value) {
                      _onSearchChanged(value);
                    },
                    onSubmitted: (v) {
                      _debounce?.cancel();
                      _search(v.trim());
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          width: context.widthOfPercentage(94),
          height: 80,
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
          height: MediaQuery.sizeOf(context).height * 0.63,
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _currentItems.isEmpty
              ? const Center(child: Text("No Current Listing"))
              : StaggeredGridView.countBuilder(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  itemCount: _currentItems.length,
                  staggeredTileBuilder: (index) => (index == 0)
                      ? StaggeredTile.count(2, 2)
                      : StaggeredTile.count(1, 1.61),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        if (!mounted) return;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                LiveBiddingPage(item: _currentItems[index]),
                          ),
                        );
                      },
                      child: _buildCard(index),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildCard(int index) {
    PublicItems _current = _currentItems[index];
    return (index == 0)
        ? Container(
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
                      CachedNetworkImage(
                        imageUrl:
                            "${Api.itemImage}${_current.imageFilenames[0]}",
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,

                        placeholder: (context, url) {
                          return const Icon(Icons.device_unknown);
                        },
                        errorListener: (value) {
                          log(value.toString());
                        },
                        errorWidget: (context, url, error) {
                          return const Icon(Icons.device_unknown);
                        },
                      ),
                      Container(
                        decoration: BoxDecoration(),
                        padding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 12,
                        ),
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
                                      CountdownText(endTime: _current.endTime),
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
                            _current.title,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight(650),
                            ),
                          ),
                          Text(
                            _current.condition.DisplayName,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight(450),
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        style: TextButton.styleFrom(
                          backgroundColor: BOXBACKGROUND,
                        ),
                        onPressed: () async {
                          await WatchlistStore.toggle(_current.id);
                          if (!mounted) return;
                          setState(() {});
                        },
                        icon: Icon(
                          (WatchlistStore.contains(_current.id)
                              ? Icons.favorite
                              : CupertinoIcons.heart),
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 7,
                        horizontal: 16,
                      ),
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
                                (_current.currentPrice == null)
                                    ? "Rs. ${prettyAmountI(_current.startingBid - _current.incrementAmount)}"
                                    : "Rs. ${prettyAmountI(_current.currentPrice!)}",
                                style: TextStyle(
                                  fontWeight: FontWeight(1000),
                                  fontSize: 24,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.trending_up,
                                    color: Colors.green[800],
                                  ),
                                  Text(
                                    "Rs. ${_current.incrementAmount} Increment",
                                    style: TextStyle(
                                      color: Colors.green[800],
                                      fontWeight: FontWeight(650),
                                    ),
                                  ),
                                ],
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
                              onPressed: () {
                                if (!mounted) return;
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        LiveBiddingPage(item: _current),
                                  ),
                                );
                              },
                              icon: const Row(
                                children: [
                                  Icon(
                                    Icons.gavel,
                                    color: Colors.white,
                                    size: 20,
                                  ),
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
          )
        : Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [DownShadow],
              borderRadius: BorderRadius.circular(12),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 150,
                  decoration: BoxDecoration(color: Colors.blue),
                  child: Stack(
                    children: [
                      CachedNetworkImage(
                        imageUrl:
                            "${Api.itemImage}${_current.imageFilenames[0]}",
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,

                        placeholder: (context, url) {
                          return const Icon(Icons.device_unknown);
                        },
                        errorListener: (value) {
                          log(value.toString());
                        },
                        errorWidget: (context, url, error) {
                          return const Icon(Icons.device_unknown);
                        },
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.directional(
                          start: 8,
                          end: 8,
                          bottom: 8,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.red[800],
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 1,
                                  ),
                                  child: Text(
                                    "● LIVE",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight(750),
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                IconButton(
                                  constraints: BoxConstraints(
                                    maxHeight: 30,
                                    maxWidth: 30,
                                  ),
                                  onPressed: () async {
                                    await WatchlistStore.toggle(_current.id);
                                    if (!mounted) return;
                                    setState(() {});
                                  },
                                  style: TextButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    iconSize: 18,
                                  ),
                                  alignment: Alignment.center,
                                  icon: Icon(
                                    (WatchlistStore.contains(_current.id)
                                        ? Icons.favorite
                                        : CupertinoIcons.heart),
                                    color: Colors.red,
                                    size: 16,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: SECONDARYCOLOR,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: 2,
                                    horizontal: 8,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: 4,
                                    children: [
                                      Icon(
                                        Icons.alarm,
                                        color: Colors.orange[900],
                                        size: 18,
                                      ),

                                      CountdownText(endTime: _current.endTime),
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

                Container(
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _current.title,
                        style: TextStyle(
                          fontWeight: FontWeight(650),
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Min Inc",
                            style: TextStyle(
                              fontWeight: FontWeight(550),
                              fontSize: 12,
                              color: Colors.grey[700],
                            ),
                          ),
                          Text(
                            "Rs. ${_current.incrementAmount}",
                            style: TextStyle(
                              color: Colors.green[900],
                              fontWeight: FontWeight(800),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        (_current.currentPrice == null)
                            ? "Rs. ${prettyAmountI(_current.startingBid - _current.incrementAmount)}"
                            : "Rs. ${prettyAmountI(_current.currentPrice!)}",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: FontWeight(800),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        decoration: BoxDecoration(
                          color: BOXBACKGROUND,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: TextButton(
                          onPressed: () {
                            if (!mounted) return;
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    LiveBiddingPage(item: _current),
                              ),
                            );
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            overlayColor: Colors.transparent,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 8,
                            children: [
                              Icon(
                                Icons.add_circle_outline,
                                color: Colors.black,
                              ),
                              Text(
                                "Bid Rs. ${(_current.currentPrice != null) ? _current.currentPrice! + _current.incrementAmount : _current.startingBid}",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 17,
                                  fontWeight: FontWeight(850),
                                ),
                              ),
                            ],
                          ),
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
