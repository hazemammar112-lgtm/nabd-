import 'package:flutter/material.dart';
import 'package:nabd_plus/custom_widgets/All_widgets_path.dart';
import 'package:nabd_plus/screens/emergency_qr_screen.dart';

class NewEmergencyQrScreen extends StatelessWidget {
  const NewEmergencyQrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff142441),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EmergencyAppTitle(
                data: "QR",
                dataColor: Color(0xffFFFFFF),
                circleColor: Color(0xff34445F),
                iconColor: Color(0xffFFFFFF),
              ),
              Expanded(child: Center(child: CustomQrExpired())),
              SizedBox(height: 50),
              InkWell(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EmergencyQrScreen(),
                    ),
                  );
                },
                child: CustomButton(
                  buttonName: "Generate a new code",
                  buttonColor: Color(0xffC8102E),
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
