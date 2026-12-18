import 'package:flutter/material.dart';
class EmergencyAppTexts extends StatelessWidget {
  const EmergencyAppTexts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Let a responder scan this to open a short role limited",
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: Color(0xffC5D0E0),
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Center(
          child: Text(
            "emergency session.",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Color(0xffC5D0E0),
            ),
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}