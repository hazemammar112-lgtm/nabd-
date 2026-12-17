import 'package:flutter/material.dart';
import 'All_screen_path.dart';

class NabdAppScreen extends StatelessWidget {
  const NabdAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     // home: MedicalInfoScreen(),
     home:EmergencyQrScreen(),
     // home :NewEmergencyQrScreen() ,
     //home: EmergencySosScreen(),
    );
  }
}