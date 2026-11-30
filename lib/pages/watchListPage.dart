import 'package:material_ui/material_ui.dart';

class WatchListPage extends StatefulWidget {
  const WatchListPage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _WatchListPageState();
  }
}

class _WatchListPageState extends State<WatchListPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("My Watchlists"));
  }
}
