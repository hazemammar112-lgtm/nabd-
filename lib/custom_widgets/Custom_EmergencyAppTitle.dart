import 'package:flutter/material.dart';

class EmergencyAppTitle extends StatelessWidget {
  final String data;
    final  Color  dataColor;
  final Color circleColor;
  final  Color iconColor; 

  const EmergencyAppTitle({super.key,required this.data ,required this.dataColor,required this.circleColor ,required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        children: [
          const SizedBox(width: 9),
           CircleAvatar(
            radius: 22,
            backgroundColor: circleColor ,//Color(0xff34445F),
            child: Icon(
              Icons.arrow_back_ios_new,
              size: 22,
              color: iconColor ,//Colors.white,
            ),
          ),
          const SizedBox(width: 12),
           Text(
            "Emergency $data",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: dataColor,
            ),
          ),
        ],
      ),
    );
  }
}
