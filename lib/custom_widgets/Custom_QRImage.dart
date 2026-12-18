import 'dart:async';
import 'package:flutter/material.dart';

class QRImage extends StatefulWidget {
  final VoidCallback onExpired;

  const QRImage({
    super.key,
    required this.onExpired,
  });

  @override
  State<QRImage> createState() => _QRImageState();
}
  
class _QRImageState extends State<QRImage> {
  static const int totalSeconds = 10;

  int remainingSeconds = totalSeconds;

  Timer? timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      }

      if (remainingSeconds == 0) {
        timer.cancel();
        widget.onExpired();
      }
    });
  }

  String get formattedTime {
    int minutes = remainingSeconds ~/ 60;
    int seconds = remainingSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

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
          padding: const EdgeInsets.symmetric(
            vertical: 20,
            horizontal: 28,
          ),
          child: Column(
            children: [
              Image.asset("assets/qr.png"),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.access_time, size: 18, color: Color(0xffE5354D)),
                  SizedBox(width: 8),
                  Text(
                    "Expires in $formattedTime",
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
                value: remainingSeconds / totalSeconds,
                backgroundColor: Color(0xffE3E8EE),
                valueColor: AlwaysStoppedAnimation<Color>(
                  Color(0xffE5354D),
                ),
                minHeight: 6,
              ),
            ],
          ),
        ),
      ),
    );
  }
}