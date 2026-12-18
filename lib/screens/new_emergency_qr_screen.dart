import 'package:flutter/material.dart';
import 'package:nabd_plus/custom_widgets/All_widgets_path.dart';
import 'package:nabd_plus/screens/All_screen_path.dart';

class NewEmergencyQrScreen extends StatelessWidget {
  const NewEmergencyQrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff142441),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              EmergencyAppTitle(data: "QR",dataColor: Color(0xffFFFFFF),circleColor: Color(0xff34445F),iconColor: Color(0xffFFFFFF),),
              CustomQrExpired(),
              CustomButton(buttonName: "Generate a new code",buttonColor: Color(0xffC8102E),),
              ],
          ),
        ),
      ),
    );
  }
}
