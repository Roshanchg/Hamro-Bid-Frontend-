import 'package:hamro_bid/pages/loginPage.dart';
import 'package:hamro_bid/pages/majorWidgets/MainAppBar.dart';
import 'package:hamro_bid/pages/majorWidgets/MainBottomNav.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
  int _bottomBarActiveIdx = 0;

  @override
  void initState() {
    super.initState();
    if (!isAuthenticated()) {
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
      body: Center(child: Text("HELLO WORLD")),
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
              });
            },
          ),
        ),
      ),
    );
  }
}
