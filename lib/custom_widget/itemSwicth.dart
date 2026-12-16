


  
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ItemSwicth extends StatelessWidget {
  const ItemSwicth({
    super.key,
    required this.value,
    required this.onChanged,
    required this.text,
  });
  final bool value;
  final Function(bool) onChanged;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Available for alerts",
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xff0E1A2B),
                      fontWeight: .w700,
                    ),
                  ),
                  Text(text, style: TextStyle(color: Color(0xff5B6778))),
                ],
              ),
              SizedBox(width: 30),
              CupertinoSwitch(
                activeTrackColor: Color(0xff0B7A6B),
                value: value,
                onChanged: onChanged,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
