import 'package:flutter/material.dart';

class EditHealth extends StatelessWidget {
  const EditHealth({super.key, required this.text1, this.text2});

  final String text1;
  final String? text2;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8),
              Text(
                text1,
                style: TextStyle(fontSize: 16, fontWeight: .w700),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (text2 != null)
                Text(text2!, style: TextStyle(color: Color(0xff5B6778))),
              SizedBox(height: 5),
            ],
          ),
        ),
        Icon(Icons.arrow_forward_ios, color: Color(0xff5B6778), size: 20),
      ],
    );
  }
}
