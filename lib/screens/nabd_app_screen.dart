import 'package:flutter/material.dart';
import 'package:nabd_plus/screens/Splashscreen.dart';

class NabdAppScreen extends StatelessWidget {
  const NabdAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      home: Splashscreen(),
    );
  }
}

