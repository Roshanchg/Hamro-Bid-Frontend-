import 'package:material_ui/material_ui.dart';

class MyBiddingPage extends StatefulWidget {
  const MyBiddingPage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _MyBiddingPageState();
  }
}

class _MyBiddingPageState extends State<MyBiddingPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("My Biddings"));
  }
}
