import 'package:flutter/material.dart';

class AppButtom extends StatelessWidget {
  const AppButtom({super.key, required this.colorBorder, required this.color, required this.text});
  final Color colorBorder;
  final Color color;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(17),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: colorBorder,
        border: Border.all(color: Color(0xffCBD3DE)),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(fontSize: 16, fontWeight: .w700, color: color),
        ),
      ),
    );
  }
}
