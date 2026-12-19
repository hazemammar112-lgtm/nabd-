import 'package:flutter/material.dart';

class CustomAlertInfo extends StatelessWidget {

  const CustomAlertInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19),
        color: Color(0xffFFFFFF),
      ),
      width: double.infinity,
      height: 134,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "WILL BE ALERTED",
              style: TextStyle(
                color: Color(0xff5B6778),
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ), // TextStyle
            ),
            SizedBox(height: 8),
            AlertInfo(SOS_Service :"Nearby first responders",SOS_Count:"3 within 2 km") ,
            AlertInfo(SOS_Service :"Registered hospitals",SOS_Count:"2 nearest") ,
            AlertInfo(SOS_Service :"Your emergency contacts",SOS_Count:"2 people") ,
          ],
        ),
      ),
    );
  }
}

class AlertInfo extends StatelessWidget {
  final String SOS_Service;
  final String SOS_Count; 
  const AlertInfo({super.key,required this.SOS_Service ,required this.SOS_Count});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(Icons.check, color: Color(0xff0B7A6B), size: 20),
        SizedBox(width: 10,) ,
        Text(
          SOS_Service ,
          style: TextStyle(
            color: Color(0xff0E1A2B),
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ), // TextStyle
        ),
        Spacer(),
        Text(
          SOS_Count,
          style: TextStyle(
            color: Color(0xff5B6778),
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ), // TextStyle
        ),
      ],
    );
  }
}
