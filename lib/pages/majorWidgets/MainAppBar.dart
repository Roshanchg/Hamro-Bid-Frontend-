import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';



AppBar mainAppBar() {
  return AppBar(
    actionsPadding: EdgeInsets.all(8),
    backgroundColor: Colors.white,
    title: const Text(
      "Hamro Bid",
      style: TextStyle(fontWeight: FontWeight(650)),
    ),
    leading: SvgPicture.asset("assets/images/logo.svg", height: 24),
    actions: [
      IconButton(
        onPressed: () {},
        icon: const Icon(Icons.notifications_outlined),
      ),
      Container(
        height: 36,
        width: 36,
        padding: EdgeInsets.all(0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          border: BoxBorder.all(color: Colors.black26),
        ),
        child: TextButton(
          style: TextButton.styleFrom(padding: EdgeInsets.all(0)),
          onPressed: () {},

          child: Image.asset("assets/images/logo.png"),
        ),
      ),
    ],
  );
}

// logo, name, noti icon, profile icon
