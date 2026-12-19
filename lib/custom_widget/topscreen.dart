import 'package:flutter/material.dart';

class TopScreen extends StatelessWidget {
  const TopScreen({super.key, required this.text1, this.text2});
  final String text1;
  final String? text2;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.only(left: 18, top: 12, bottom: 12, right: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Color(0xffE3E8EE)),
            color: Colors.white,
          ),
          child: Column(
            children: [
              Center(
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.arrow_back_ios),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              text1,
              style: TextStyle(
                fontSize: 22,
                fontWeight: .w700,
                color: Color(0xff0E1A2B),
              ),
            ),
            if (text2 != null)
              Text(
                text2!,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: .w700,
                  color: Color(0xff5B6778),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
