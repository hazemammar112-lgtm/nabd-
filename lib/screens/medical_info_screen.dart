
import 'package:flutter/material.dart';
import 'package:nabd_plus/custom_widgets/All_widgets_path.dart';
import 'package:nabd_plus/screens/All_screen_path.dart';

class MedicalInfoScreen extends StatelessWidget {
  const MedicalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomName(),
            SizedBox(height: 6),
            CustomShowQr(),
            SizedBox(height: 10),
            CustomMedicalCards(),
            SizedBox(height: 8),
            CustomMedcineItems(),
          ],
        ),
      ),
    );
  }
}
