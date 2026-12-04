import 'dart:developer';

import 'package:material_ui/material_ui.dart';

class AddBiddingPage extends StatefulWidget {
  const AddBiddingPage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _AddBiddingPageState();
  }
}

class _AddBiddingPageState extends State<AddBiddingPage> {
  int _totalInsertedImages = 4;
  @override
  void initState() {
    super.initState();
    fillItems();
  }

  List<String> items = [];

  void fillItems() {
    if (items.length >= 4) {
      return;
    }
    for (int i = 0; i < _totalInsertedImages; i++) {
      items.add("value");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleTextStyle: TextStyle(fontSize: 14, color: Colors.black),
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Auction Setup",
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight(650),
                color: Colors.orange[900],
              ),
            ),
            Text(
              "Step 1 of 2: Item Details",
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight(600),
                color: Colors.black,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              "Cancel",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight(550),
                color: Colors.blueGrey,
              ),
            ),
          ),
        ],
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          double smallWidth = constraints.maxWidth - 290;
          double bigWidth = constraints.maxWidth - 160;
          fillItems();
          log(items.toString());
          return ListView(
            children: [
              const SizedBox(height: 20),
              Container(
                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    ...items.map((e) {
                      log("E: " + e);
                      return Container(
                        height: 160,
                        width: smallWidth,
                        decoration: BoxDecoration(
                          color: Colors.lightBlueAccent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(e),
                      );
                    }),

                    (_totalInsertedImages <= 5)
                        ? Container(
                            height: 160,
                            width: bigWidth,
                            decoration: BoxDecoration(
                              color: Colors.lightBlueAccent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text("a"),
                          )
                        : const SizedBox(),
                  ],
                ),
              ),
              Container(),
              Container(),
              Container(),
              Container(),
              Container(),
              Container(),
            ],
          );
        },
      ),
    );
  }
}
