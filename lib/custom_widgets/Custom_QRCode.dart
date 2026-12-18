 import 'package:flutter/material.dart';
class QRCode extends StatelessWidget {
  const QRCode({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
  width: 214,
  height: 47,
  decoration: BoxDecoration(
    color: Color(0xff142441),
    borderRadius: BorderRadius.circular(22),
    border: Border.all(color: Color(0xffFFFFFF)),
  ),
  child: Center(
    child: Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.replay, size: 18, color: Color(0xffFFFFFF)),
        SizedBox(width: 8),
        Text(
          "Generate a new code",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color(0xffFFFFFF),
          ),
        ),
      ],
    ),
  ),
),
    );
  }
}