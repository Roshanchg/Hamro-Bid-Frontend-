import 'dart:developer';

import 'package:hamro_bid/classes/User.dart';
import 'package:hamro_bid/classes/UserCache.dart';
import 'package:hamro_bid/pages/homePage.dart';
import 'package:hamro_bid/pages/loginPage.dart';
import 'package:hamro_bid/pages/majorWidgets/MainAppBar.dart';
import 'package:hamro_bid/pages/majorWidgets/MainBottomNav.dart';
import 'package:hamro_bid/pages/myBidsPage.dart';
import 'package:hamro_bid/pages/navigation.dart';
import 'package:hamro_bid/pages/profilePage.dart';
import 'package:hamro_bid/pages/watchListPage.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/jwt.dart';
import 'package:hamro_bid/services/network/refreshAuth.dart';
import 'package:hamro_bid/shared/usefulFunctions.dart';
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
  bool? _authed;
  var pages = [HomePage(), WatchListPage(), MyBiddingPage(), ProfilePage()];

  int _activePageIdx = 0;
  @override
  void initState() {
    super.initState();
    activePage.addListener(_onPageChanged);
    _checkAuth();
  }

  void _onPageChanged() {
    if (!mounted) return;
    if (activePage.value == -1) {
      return;
    }
    setState(() {
      _activePageIdx = activePage.value;
      _bottomBarActiveIdx = _activePageIdx;
    });
  }

  @override
  void dispose() {
    activePage.removeListener(_onPageChanged);
    super.dispose();
  }

  Future<void> _checkAuth() async {
    await dumpSecureStorage();
    bool ok = await isAuthenticated();
    User? user = await UserCache.load();
    String? access = await TokenStore.access();
    if (ok) {
      UserCache.clear();
      UserCache.save(Session.current!);
    } else if (user != null && access != null) {
      ok = true;

      Session.set(u: user, accessToken: access);
    }
    if (await TokenStore.refresh() != null) {
      var _res = await refreshAuth();
      if (_res.err != null) {
        log("error: ${_res.err!.msg}");
      }
      ok = _res.ok;
    } else {
      ok = false;
      await UserCache.clear();
      Session.clear();
      log("Relogin");
    }
    setState(() {
      _authed = ok;
    });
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
    return (_authed == null)
        ? Scaffold(body: Center(child: CircularProgressIndicator()))
        : Scaffold(
            appBar: mainAppBar(),
            bottomNavigationBar: SafeArea(
              child: Container(
                height: 60,
                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                decoration: BoxDecoration(color: Colors.white),
                child: MainBottomNav(
                  activeIndex: _bottomBarActiveIdx,
                  onTap: (idx) {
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
