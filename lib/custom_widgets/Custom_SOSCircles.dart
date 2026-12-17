import 'package:flutter/material.dart';

class CustomSoscircles extends StatelessWidget {
  const CustomSoscircles({super.key});
  TextStyle sameStyle() {
    return TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w400,
      color: Color(0xffC5D0E0),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: Color(0xffF8D6DF),
            radius: 122,
            child: Center(
       child:CircleAvatar(
            backgroundColor: Color(0xffEFAFC0),
            radius: 98,
       child:CircleAvatar(
            backgroundColor: Color(0xffC8102E),
            radius: 76,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              
                             Text    (      
             "SOS",
             style: TextStyle (
                        color: Color(0xffFFFFFF),
                        fontSize: 44,
                      fontWeight: FontWeight.w700,
                          ), // TextStyle 
                     ), 
            Text    (      
             "Hold to send",
             style: TextStyle (
                        color: Color(0xffFFFFFF),
                        fontSize: 13,
                      fontWeight: FontWeight.w700,
                          ), // TextStyle 
                     ), 
              ],
      
            ),
      
       )
            
      
              )
            ),
          ),
         
        ],
      ),
    );
  }
}
