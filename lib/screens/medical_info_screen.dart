import 'package:flutter/material.dart';
import 'package:nabd_plus/custom_widgets/All_widgets_path.dart';

class MedicalInfoScreen extends StatelessWidget {
  const MedicalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomText(
        text: "Good evening",
        color: Color(0xff5B6778),
        fontSize: 13,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
