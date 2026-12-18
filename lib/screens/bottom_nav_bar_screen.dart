
import 'package:flutter/material.dart';
import 'package:nabd_plus/screen/donorProfile.dart';
import 'package:nabd_plus/screens/All_screen_path.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int currentScreen = 0;

  bool showBottomNav = true;

  List<Widget> Screens = [
    MedicalInfoScreen(),
    EmergencyQrScreen(),
    EmergencySosScreen(),
    DonorProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Screens[currentScreen],

      bottomNavigationBar: showBottomNav
          ? BottomNavigationBar(
             onTap: (index) {
  

  setState(() {
    currentScreen = index;

    if (index == 0) {
      showBottomNav = true;
    } else {
      showBottomNav = false;
    }
  });
},
              currentIndex: currentScreen,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: const Color(0xffA30D26),
              unselectedItemColor: const Color(0xff4A5568),
              selectedLabelStyle: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.verified_user_outlined, size: 24),
                  label: "Passport",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.qr_code, size: 24),
                  label: "My QR",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.warning_amber_outlined, size: 24),
                  label: "SOS",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.water_drop_outlined, size: 24),
                  label: "Donate",
                ),
              ],
            )
          : null,
    );
  }
}
