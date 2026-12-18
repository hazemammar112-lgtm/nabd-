import 'package:flutter/material.dart';

class StatBox extends StatelessWidget {
  const StatBox({super.key, required this.text1, required this.text2});
  final String text1;
  final String text2;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      width: 117,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xffE3E8EE)),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            text1,
            style: TextStyle(
              fontWeight: .w700,
              fontSize: 22,
              color: Color(0xff0E1A2B),
            ),
          ),
          Text(
            text2,
            style: TextStyle(
              color: Color(0xff5B6778),
              fontWeight: .w700,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
