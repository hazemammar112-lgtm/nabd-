import 'package:flutter/material.dart';
import 'package:nabd_plus/Category/NabdLogo.dart';
import 'package:nabd_plus/screens/welcomeRole.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  void initState(){
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const Welcomerole()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: const Color(0xff12233F),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    NabdLogo(
                      textColor: Colors.white,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Every second counts.',
                      style: TextStyle(
                        color: Color(0xffC5D0E0),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: FractionallySizedBox(
                  widthFactor: 0.4,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: const LinearProgressIndicator(
                      value: 0.35,
                      minHeight: 4,
                      color: Color(0xffFF5C73),
                      backgroundColor: Color(0xff2A3A57),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


