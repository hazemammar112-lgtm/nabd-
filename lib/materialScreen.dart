import 'package:flutter/material.dart';
// import 'package:nabd_plus/screen/bloodRequest.dart';
// import 'package:nabd_plus/screen/donorregistration.dart';
// import 'package:nabd_plus/custom_widget/topscreen.dart';
import 'package:nabd_plus/screen/notifications.dart';

// import 'package:nabd_plus/screen/Bottomnavbar.dart';
// import 'package:nabd_plus/screen/settingsScreen.dart';
// import 'package:nabd_plus/screen/bloodRequest.dart';
// import 'package:nabd_plus/screen/OflineScreen.dart';
// import 'package:nabd_plus/screen/donorregistration.dart';

class Screen extends StatelessWidget {
  const Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Notifications(),
      // SettingsScreen(),
      // Bottomnavbar(),
      // BloodRequest(),
      // DonorScreen(),
      // OflineScreen(),
    );
  }
}
