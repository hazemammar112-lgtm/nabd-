import 'package:flutter/material.dart';

class CustomSOSStartTexts extends StatelessWidget {
  const CustomSOSStartTexts({super.key});
  TextStyle sameStyle() {
    return TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xff4A2530),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [

        Text(
          "Press and hold for 3 seconds. Your live location\nand identity token go to nearby responders and",
          style: sameStyle() ,
          maxLines: 3,
        ),
        Center(
          child: Text(
            "hospitals.",
            style: sameStyle() ,
          ),
        ),
      ],
    );
  }
}
