import 'package:flutter/material.dart';

class CustomShowQr extends StatelessWidget {
  const CustomShowQr({super.key});

  @override
  Widget build(BuildContext context) {
    return 
Container(
  decoration: BoxDecoration(
 borderRadius: BorderRadius.circular(17),
color: Color(0xff12233F),
                 ),
 height: 88,width: 350,
child: Padding(
  padding: const EdgeInsets.all(13.0),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
    decoration: BoxDecoration(
   borderRadius: BorderRadius.circular(17),
  color: Color(0xffFFFFFF),
  image: DecorationImage(image:AssetImage("images/Icon.png")) , 
                   ),
   height: 56,width: 56,
  
          ) ,
          Column(
            
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text    (      
           "Show emergency QR",
           style: TextStyle (
                      color: Color(0xffFFFFFF),
                      fontSize: 16,
                    fontWeight: FontWeight.w700,
                        ), // TextStyle 
                   ), // Text 

        Text    (      
           "Opaque token. No medical data\nstored on it.",
              style: TextStyle (
                      color: Color(0xffC5D0E0),
                      fontSize: 13,
                    fontWeight: FontWeight.w400,
                        ), // TextStyle 
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                   ), // Text 
            ],
          ),
        Icon(Icons.chevron_right, color:Color(0xffE3E8EE) ,),
        ],
      
  ),
),

);
  }
}