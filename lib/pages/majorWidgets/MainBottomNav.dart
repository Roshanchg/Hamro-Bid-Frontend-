import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:hamro_bid/pages/views/addBiddingPage.dart';
import 'package:material_ui/material_ui.dart';

class MainBottomNav extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int> onTap;
  const MainBottomNav({
    super.key,
    required this.activeIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _buildItem(0, Icons.home, "Home"),
        _buildItem(1, CupertinoIcons.heart, "Watchlist"),

        IconButton(
          style: TextButton.styleFrom(
            backgroundColor: SEEDCOLOR,
            foregroundColor: Colors.white,
            iconSize: 40,
            elevation: 3,
            shadowColor: SEEDCOLOR,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return AddBiddingPage();
                },
              ),
            );
          },
          icon: const Icon(Icons.add),
        ),

        _buildItem(2, Icons.gavel, "My Bids"),
        _buildItem(3, Icons.person_2_outlined, "Profile"),
      ],
    );
  }

  IconButton _buildItem(int index, IconData iconData, String label) {
    final bool isSelected = (index == activeIndex);
    return IconButton(
      onPressed: () => onTap(index),
      icon: Column(
        children: [
          Icon(iconData, color: isSelected ? SEEDCOLOR : Color(0xff383838)),
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight(480),
              color: isSelected ? SEEDCOLOR : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
