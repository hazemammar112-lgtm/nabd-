import 'package:flutter/material.dart';
class Scan extends StatelessWidget {
  const Scan({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
    
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.shield_outlined, color: Color(0xffD0D5DD), size: 20),
        SizedBox(width: 10),
        Text(
          "Every scan is recorded in your access log, and\nyou are notified when someone opens your\nprofile.",
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: Color(0xffC5D0E0),
          ),
        ),
      ],
    );
  }
}
