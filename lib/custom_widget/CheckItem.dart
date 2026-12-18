import 'package:flutter/material.dart';

class CheckItem extends StatelessWidget {
  const CheckItem({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        
        Icon(
          Icons.check,
          color: Color(0xff0B7A6B),
          size: 18,
          fontWeight: .w600,
        ),
        SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            fontWeight: .w700,
            color: Color(0xff0E1A2B),
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}
