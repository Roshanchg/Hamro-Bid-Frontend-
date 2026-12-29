import 'dart:async';
import 'dart:developer';
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:hamro_bid/pages/navigation.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/network/changePfp.dart';
import 'package:hamro_bid/services/network/getStates.dart';
import 'package:hamro_bid/services/network/requiredConstants.dart';
import 'package:hamro_bid/shared/usefulFunctions.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<StatefulWidget> createState() {
    return _ProfilePageState();
  }
}

class _ProfilePageState extends State<ProfilePage> {
  final imgPicker = ImagePicker();
  bool _imageLoaded = true;
  String path = "${Api.pfp}/${Session.current?.id}";
  @override
  void initState() {
    super.initState();
    _loadinfo();
  }

  Future<void> _loadinfo() async {
    await UserStatsStore.load();
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [DownShadow],
            gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              stops: [0.4, 0.7, 1],
              colors: [
                Colors.white,
                Colors.white12,
                SEEDCOLOR.withValues(alpha: .1),
              ],
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: 0, vertical: 24),
          child: Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () async {
                  if (_imageLoaded == false) {
                    return;
                  }
                  if (!mounted) return;
                  setState(() {
                    _imageLoaded = false;
                  });
                  try {
                    final picked = await imgPicker.pickImage(
                      source: ImageSource.gallery,
                    );
                    if (picked == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("No Image Picked")),
                      );
                    } else {
                      await changePfp(imgpath: picked.path);
                      await CachedNetworkImage.evictFromCache(
                        "${Api.pfp}/${Session.current?.id}",
                      );
                      pfpVersion.value++;
                    }
                  } catch (_) {
                    log("err");
                  } finally {
                    if (!mounted) return;
                    setState(() {
                      _imageLoaded = true;
                    });
                  }
                },
                child: Container(
                  width: 100,
                  height: 100,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: BoxBorder.all(
                      color: BOXBACKGROUND,
                      width: 6,
                      style: BorderStyle.solid,
                    ),
                    color: Colors.green,
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ImageFiltered(
                        imageFilter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                        child: CircleAvatar(
                          radius: 24,
                          child: ClipOval(
                            child: (_imageLoaded)
                                ? CachedNetworkImage(
                                    imageUrl: path,
                                    fit: BoxFit.cover,
                                    width: 100,
                                    height: 100,

                                    placeholder: (context, url) {
                                      return const Icon(Icons.person_2);
                                    },
                                    errorListener: (value) {
                                      log(value.toString());
                                    },
                                    errorWidget: (context, url, error) {
                                      return const Icon(Icons.person_2);
                                    },
                                  )
                                : Icon(Icons.person_2),
                          ),
                        ),
                      ),
                      Icon(Icons.camera_alt, color: Colors.white, size: 30),
                    ],
                  ),
                ),
              ),
              Text(
                Session.current!.name,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight(750)),
              ),
              Text(
                Session.current!.email,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight(450),
                  color: Colors.black87,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: BOXBACKGROUND,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 20),

                child: Text(
                  "● member since ${formatLocal(Session.current!.createdAt, monthName: true)}",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 90,
                width: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [DownShadow],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Text(
                      (UserStatsStore.stats == null)
                          ? "0"
                          : UserStatsStore.stats!.activeListings.toString(),
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight(700),
                        color: Colors.orange,
                      ),
                    ),
                    Text(
                      "ACTIVE\nLISTING",
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight(450),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 90,
                width: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [DownShadow],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Text(
                      (UserStatsStore.stats == null)
                          ? "0"
                          : UserStatsStore.stats!.activeBids.toString(),
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight(700),
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      "PLACED\nBIDS",
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight(450),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 90,
                width: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [DownShadow],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      (UserStatsStore.stats == null)
                          ? "0"
                          : UserStatsStore.stats!.wins.toString(),
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight(700),
                        color: Colors.green,
                      ),
                    ),
                    Text(
                      "AUCTIONS\nWON",
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight(450),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Text(
                "Manage Account",
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight(450)),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [DownShadow],
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                child: Column(
                  spacing: 12,
                  children: [
                    TextButton(
                      onPressed: () {
                        activePage.value = -1;

                        activePage.value = 2;
                        myBidsActiveIdx.value = 0;
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            spacing: 16,
                            children: [
                              Container(
                                height: 36,
                                width: 36,
                                decoration: BoxDecoration(
                                  color: SEEDCOLOR.withValues(alpha: .1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  CupertinoIcons.tag,
                                  color: SEEDCOLOR,
                                  size: 20,
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "My active bidding",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    "${(UserStatsStore.stats == null) ? 0 : UserStatsStore.stats!.activeBids} active bidded items",
                                    style: TextStyle(
                                      color: Color(0x88000000),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        log("SECOND");
                        activePage.value = -1;
                        activePage.value = 2;
                        myBidsActiveIdx.value = 3;
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            spacing: 16,
                            children: [
                              Container(
                                height: 36,
                                width: 36,
                                decoration: BoxDecoration(
                                  color: BOXBACKGROUND,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.gavel,
                                  color: Colors.blueGrey,
                                  size: 20,
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "My auction history",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    "${(UserStatsStore.stats == null) ? 0 : UserStatsStore.stats!.activeListings} active listings",
                                    style: TextStyle(
                                      color: Color(0x88000000),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        activePage.value = 1;
                        myBidsActiveIdx.value = 0;
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            spacing: 16,
                            children: [
                              Container(
                                height: 36,
                                width: 36,
                                decoration: BoxDecoration(
                                  color: Colors.red[100],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  CupertinoIcons.heart,
                                  color: Colors.red,
                                  size: 24,
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Saved Watchlist",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    "${(UserStatsStore.stats == null) ? 0 : UserStatsStore.stats!.watchlists} watchlist items",
                                    style: TextStyle(
                                      color: Color(0x88000000),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        TextButton(
          style: TextButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 249, 220, 223),
          ),

          onPressed: () async {
            authState.value = false;
          },
          child: const Row(
            spacing: 8,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout, color: Color.fromARGB(255, 60, 17, 14)),
              Text(
                "Log Out",
                style: TextStyle(color: Color.fromARGB(255, 62, 16, 13)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Text("HamroBid Nepal v1.0 ", textAlign: TextAlign.center),
        const SizedBox(height: 24),
      ],
    );
  }
}
