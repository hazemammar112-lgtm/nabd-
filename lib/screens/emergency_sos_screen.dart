import 'package:flutter/material.dart';
import 'package:nabd_plus/custom_widgets/All_widgets_path.dart';
import 'package:nabd_plus/screens/All_screen_path.dart';

class EmergencySosScreen extends StatelessWidget {
  const EmergencySosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFCECEF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EmergencyAppTitle(data: "SOS",dataColor: Color(0xff34445F),circleColor: Color(0xffFFFFFF ),iconColor: Color(0xff0E1A2B),),
             // const SizedBox(height: 17),
              const SizedBox(height: 10),
              CustomSOSStartTexts(),
              const SizedBox(height: 16),
              CustomSoscircles(),
              const SizedBox(height: 16),
              cardInfo(cardName: "Map",),
              const SizedBox(height: 8),
              CustomAlertInfo(),
              const SizedBox(height: 8),
              CustomButton(buttonName:"Report for someone else",buttonColor: Color(0XffFFFFFF),buttonColorText: Color(0xff0E1A2B),),
               const SizedBox(height: 12),
              CustomSOSEndTexts(),

            ],
          ),
        ),
      ),
    );
  }
}