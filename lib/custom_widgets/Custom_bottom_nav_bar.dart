import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});
  TextStyle Last_3_icons_style() {
    return TextStyle(
      color: Color(0xff4A5568),
      fontSize: 11,
      fontWeight: FontWeight.w700,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      width: 390,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(18),
          bottomRight: Radius.circular(18),
        ),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.verified_user_outlined, size: 24 ,color: Color(0xffA30D26),),
              Text(
                'Passport',
                style: TextStyle(
                  color: Color(0xffA30D26),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

      

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.qr_code, size: 24 ,color: Color(0xff4A5568),),
              Text('My QR', style: Last_3_icons_style()),
            ],
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.warning_amber_outlined, size: 24 ,color: Color(0xff4A5568),),
              Text('SOS', style: Last_3_icons_style()),
            ],
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.water_drop_outlined,
                size: 24,
                color: Color(0xff4A5568),
              ),
              Text('Donate', style: Last_3_icons_style()),
            ],
          ),
        ],
      ),
    );
  }
}
