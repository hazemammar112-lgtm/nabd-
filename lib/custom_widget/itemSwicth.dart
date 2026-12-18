import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ItemSwicth extends StatelessWidget {
  const ItemSwicth({
    super.key,
    required this.value,
    required this.onChanged,
    this.text2,
    required this.text1,
  });
  final bool value;
  final Function(bool) onChanged;
  final String text1;
  final String? text2;

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      text1,
                      style: TextStyle(
                        fontSize: 18,
                        color: Color(0xff0E1A2B),
                        fontWeight: .w700,
                      ),
                    ),
                    if (text2 != null)
                      Text(text2!, style: TextStyle(color: Color(0xff5B6778))),
                  ],
                ),
              ),
              CupertinoSwitch(
                activeTrackColor: Color(0xff0B7A6B),
                value: value,
                onChanged: onChanged,
              ),
            ],
          ),
        ],
      );
  
  }
}
