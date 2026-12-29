import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hamro_bid/pages/navigation.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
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

          child: CircleAvatar(
            radius: 24,
            child: ClipOval(
              child: ValueListenableBuilder<int>(
                valueListenable: pfpVersion,
                builder: (context, v, _) {
                  return CachedNetworkImage(
                    key: ValueKey("pfp-$v"),
                    imageUrl: "${Api.pfp}/${Session.current?.id}",
                    fit: BoxFit.cover,
                    width: 48,
                    height: 48,
                    placeholder: (context, url) {
                      return const Icon(Icons.person);
                    },
                    errorListener: (value) {
                      log(value.toString());
                    },
                    errorWidget: (context, url, error) {
                      return const Icon(Icons.person);
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

// logo, name, noti icon, profile icon
