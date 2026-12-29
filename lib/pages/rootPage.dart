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
    authState.addListener(_onLogout);
    _checkAuth();
    if (!authState.value) {}
    WidgetsBinding.instance.addPostFrameCallback((_) => _onLogout());
  }


  Future<void> _onLogout() async {
    if (authState.value) return;
    await logout();
    if (!mounted) return;
    final messanger = ScaffoldMessenger.of(context);
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (_) => false,
    );
    messanger.showSnackBar(
      SnackBar(content: Text("Unable to Refresh Access Token, Relogin")),
    );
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
    authState.removeListener(_onLogout);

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
      if (!mounted) return;
      if (_res.err != null) {
        log("error: ${_res.err!.msg}");
      }
      ok = _res.ok;
    } else {
      ok = false;
      await UserCache.clear();
      Session.clear();
    }
    if (!mounted) return;
    setState(() {
      _authed = ok;
    });
    authState.value = ok;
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
