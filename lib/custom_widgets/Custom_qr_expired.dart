import 'package:flutter/material.dart';

class CustomQrExpired extends StatelessWidget {
  const CustomQrExpired({super.key});
  TextStyle sameStyle() {
    return TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w400,
      color: Color(0xffC5D0E0),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          backgroundColor: Color(0xffE3E8EE),
          radius: 46,
          child: Center(
            child: Icon(Icons.access_time, size: 36, color: Color(0xffC8102E)),
          ),
        ),
        SizedBox(height: 23),
        Center(
          child: Text(
            "This code has expired",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Color(0xffFFFFFF),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(height: 12),
        Center(
          child: Text(
            "For your safety, the emergency QR only",
            style: sameStyle() ,
          ),
        ),
        Text(
          "works for a few minutes. Make a new one and",
          style: sameStyle() ,
        ),
        Center(
          child: Text(
            "it is ready at once.",
            style: sameStyle() ,
          ),
        ),
      ],
    );
  }
}
