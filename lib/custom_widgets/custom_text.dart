import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final Color color;
  final double fontSize;
  final FontWeight fontWeight;
  final int maxLines;
  final TextOverflow overflow;

  const CustomText({
    super.key,
    required this.text,
    required this.color,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w400,
    this.maxLines = 1,
    this.overflow = TextOverflow.ellipsis,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
/*  Caliing
CustomText(
  data: "Welcome",
  color: Colors.green,
  fontSize: 24,
  fontWeight: FontWeight.bold,
  maxLines: 2,
  overflow: TextOverflow.clip,
)
*/
