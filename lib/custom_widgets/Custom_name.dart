import 'package:flutter/material.dart';
class CustomName extends StatelessWidget {
  const CustomName({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text    (      
           "Good evening",
           style: TextStyle (
                      color: Color(0xff5B6778),
                      fontSize: 13,
                    fontWeight: FontWeight.w700,
                        ), // TextStyle 
                   ), 
          Text    (      
           "Sara Hassan",
           style: TextStyle (
                      color: Color(0xff0E1A2B),
                      fontSize: 24,
                    fontWeight: FontWeight.w700,
                        ), // TextStyle 
                   ), // Text // Text 
          ],
        ),
        Spacer(),
        CircleAvatar(
          backgroundColor: Color(0xff12233F),
          child: Text    (      
           "SH",
           style: TextStyle (
                      color: Color(0xffFFFFFF),
                      fontSize: 16,
                    fontWeight: FontWeight.w400,
                        ), // TextStyle 
                   ), 
          
        ),
      ],
    );
  }
}
