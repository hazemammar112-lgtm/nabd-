import 'package:flutter/material.dart';
import 'package:nabd_plus/custom_widget/bottom.dart';
import 'package:nabd_plus/custom_widget/notificationCart.dart';
import 'package:nabd_plus/custom_widget/topscreen.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF4F4F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            children: [
              TopScreen(text1: "Notifications"),
              SizedBox(height: 20),
              NotificationCard(
                colorbord: Color(0xffFDECEF),
                icon: Icons.remove_red_eye_outlined,
                colorICon: Color(0xffC8102E),
                text1: "Someone opened your emergency card",
                text2:
                    "Resp. A. Fawzy, first responder. The session lasts 10 minutes.",
                history: "Just now",
              ),
              SizedBox(height: 12),
              NotificationCard(
                colorbord: Color(0xffFDECEF),
                icon: Icons.water_drop_outlined,
                colorICon: Color(0xffC8102E),
                text1: "Urgent blood request near you",
                text2:
                    "O− needed at Mansoura University Hospital, 2.4 km away. Respond within 2:30.",
                history: "12 min ago",
              ),
              SizedBox(height: 12),
              NotificationCard(
                colorbord: Color(0xffE4F5F2),
                icon: Icons.check,
                colorICon: Color(0xff075E52),
                text1: "Donation confirmed",
                text2:
                    "Mansoura University Hospital confirmed your donation. Thank you.",
                history: "Yesterday",
                contanier: false,
              ),
              SizedBox(height: 12),
              NotificationCard(
                colorbord: Color(0xffE8EEF8),
                icon: Icons.replay,
                colorICon: Color(0xff1B3A6B),
                text1: "Your QR code was renewed",
                text2: "A new code is ready and the old one no longer works.",
                history: "25 Nov",
                contanier: false,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppNavBar(),
    );
  }
}
