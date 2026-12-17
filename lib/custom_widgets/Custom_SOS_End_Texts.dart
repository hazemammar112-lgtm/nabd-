import 'package:flutter/material.dart';

class CustomSOSEndTexts extends StatelessWidget {
  const CustomSOSEndTexts({super.key});
  TextStyle sameStyle() {
    return TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      color: Color(0xff5B6778),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [

        Text(
          "Nabd+ does not contact official emergency services. If you",
          style: sameStyle() ,
        ),
        Center(
          child: Text(
            "can, call your local emergency number as well..",
            style: sameStyle() ,
          ),
        ),
      ],
    );
  }
}
