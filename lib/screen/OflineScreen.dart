import 'package:flutter/material.dart';
import 'package:nabd_plus/custom_widget/AppButtom.dart';

class OflineScreen extends StatelessWidget {
  const OflineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 210),
              Center(child: Image.asset("assets/Row.png")),
              SizedBox(height: 22),
              Text(
                "You are offline",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: .w700,
                  color: Color(0xff0E1A2B),
                ),
              ),
              SizedBox(height: 12),
              Text(
                "Your health passport and emergency QR are\n saved on this phone. SOS and live alerts need\n a connection.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Color(0xff344256)),
              ),
              SizedBox(height: 230),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: AppButtom(
                  colorBorder: Color(0xffC8102E),
                  text: "Try again",
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 10),
              InkWell(
                onTap: () {},
                child: AppButtom(
                  colorBorder: Colors.white,
                  color: Colors.black,
                  text: "Open my emergency QR",
                ),
              ),
              SizedBox(height: 13),
              Text(
                "We will reconnect on our own when the signal is back.",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: .w500,
                  color: Color(0xff5B6778),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
