import 'package:flutter/material.dart';
import 'package:nabd_plus/screens/Splashscreen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      home: const Splashscreen()
      
    );
  }
}