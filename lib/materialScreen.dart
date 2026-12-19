import 'package:flutter/material.dart';
import 'package:nabd_plus/screen/notifications.dart';

class Screen extends StatelessWidget {
  const Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Notifications(),
      // Bottomnavbar(),
    );
  }
}
