import 'package:flutter/material.dart';
class QRImage extends StatelessWidget {
  const QRImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 292,
        height: 337,
        decoration: BoxDecoration(
          color: Color(0xffFFFFFF),
          borderRadius: BorderRadius.circular(17),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 28),
          child: Column(
            children: [
              Image.asset("images/qr.png"),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.access_time, size: 18, color: Color(0xffE5354D)),
                  SizedBox(width: 8),
                  const Text(
                    "Expires in 04:32",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff0E1A2B),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              LinearProgressIndicator(
                value: 0.9,
                backgroundColor: Color(0xffE3E8EE),
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xffE5354D)),
                minHeight: 6,
              ),
            ],
          ),
        ),
      ),
    );
  }
}