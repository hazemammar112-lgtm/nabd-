import 'package:flutter/material.dart';


import 'package:nabd_plus/screens/All_screen_path.dart';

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
    
  InkWell(
  onTap: () {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => BottomNavBar(),
      ),
      (route) => false,
    );
  },
  child: CircleAvatar(
    radius: 22,
    backgroundColor: circleColor,
    child: Icon(
      Icons.arrow_back_ios_new,
      size: 22,
      color: iconColor,
    ),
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
