import 'package:flutter/material.dart';
import 'package:nabd_plus/custom_widgets/All_widgets_path.dart';
import 'All_screen_path.dart';

class NabdAppScreen extends StatelessWidget {
  const NabdAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MedicalInfoScreen(),
    );
  }
}