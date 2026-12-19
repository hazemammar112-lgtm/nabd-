import 'package:flutter/material.dart';
import 'package:nabd_plus/screens/bottom_nav_bar_screen.dart';

class AppNavBar extends StatelessWidget {
  AppNavBar({super.key});
  int currentIndex = 3;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (value) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => BottomNavBar(startIndex: value),
          ),
        );
      },
      type: BottomNavigationBarType.fixed,
      unselectedItemColor: Color(0xff4A5568),
      selectedItemColor: Color(0xff4A5568),
      selectedLabelStyle: TextStyle(fontSize: 12),
      unselectedLabelStyle: TextStyle(fontSize: 12),
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.gpp_good_outlined),
          label: "Passport",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: "My QR"),
        BottomNavigationBarItem(
          icon: Icon(Icons.warning_amber_outlined),
          label: "SOS",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.water_drop_outlined),
          label: "Donate",
        ),
      ],
    );
  }
}
