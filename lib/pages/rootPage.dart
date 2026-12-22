import 'dart:developer';

import 'package:hamro_bid/pages/homePage.dart';
import 'package:hamro_bid/pages/loginPage.dart';
import 'package:hamro_bid/pages/majorWidgets/MainAppBar.dart';
import 'package:hamro_bid/pages/majorWidgets/MainBottomNav.dart';
import 'package:hamro_bid/pages/myBidsPage.dart';
import 'package:hamro_bid/pages/profilePage.dart';
import 'package:hamro_bid/pages/watchListPage.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:material_ui/material_ui.dart';

class RootPage extends StatefulWidget {
  const RootPage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _RootPageState();
  }
}

class _RootPageState extends State<RootPage> {
  int _bottomBarActiveIdx = 0;
  var pages = [HomePage(), WatchListPage(), MyBiddingPage(), ProfilePage()];

  int _activePageIdx = 0;
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    final ok = await isAuthenticated();
    log(ok.toString());
    if (!mounted) return;

    if (!ok) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginPage()),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: mainAppBar(),
      bottomNavigationBar: SafeArea(
        child: Container(
          height: 60,
          padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
          decoration: BoxDecoration(color: Colors.white),
          child: MainBottomNav(
            activeIndex: _bottomBarActiveIdx,
            onTap: (idx) {
              log("IDX: ${_bottomBarActiveIdx}");
              setState(() {
                _bottomBarActiveIdx = idx;
                _activePageIdx = _bottomBarActiveIdx;
              });
            },
          ),
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            height: constraints.maxHeight,
            padding: EdgeInsets.symmetric(vertical: 4, horizontal: 12),
            child: pages[_activePageIdx],
          );
        },
      ),
    );
  }
}
