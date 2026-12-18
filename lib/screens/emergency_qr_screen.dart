
import 'package:flutter/material.dart';
import 'package:nabd_plus/custom_widgets/All_widgets_path.dart';
import 'package:nabd_plus/screens/All_screen_path.dart';

class EmergencyQrScreen extends StatelessWidget {
  const EmergencyQrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff142441),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EmergencyAppTitle(
                data: "QR",
                dataColor: Color(0xffFFFFFF),
                circleColor: Color(0xff34445F),
                iconColor: Color(0xffFFFFFF),
              ),
              const SizedBox(height: 22),
              EmergencyAppTexts(),
              const SizedBox(height: 22),

              QRImage(
                onExpired: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NewEmergencyQrScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 22),
              QRCode(),
              const SizedBox(height: 22),
              cardInfo(cardName: "NFC"),
              const SizedBox(height: 33),
              Scan(),
            ],
          ),
        ),
      ),
    );
  }
}
