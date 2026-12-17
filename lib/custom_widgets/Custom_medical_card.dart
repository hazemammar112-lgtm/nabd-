import 'package:flutter/material.dart';
class MedicalCard extends StatelessWidget {
  final List<Widget> children;

  const MedicalCard({
    super.key,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 169,
      height: 103,

      padding: EdgeInsets.only(left: 17 ,right: 17 , top: 15 , bottom: 13.5),
      decoration: BoxDecoration(
        color: Color(0xffFFFFFF),
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}



class CustomMedicalCards extends StatelessWidget {
  const CustomMedicalCards({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          MedicalCard(
            children: [
              Text(
                "BLOOD GROUP",
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xff5B6778),
                  fontWeight:FontWeight.w700 ,
                ),
              ),
             
              SizedBox(height: 5),
               Image.asset("images/bloodtype.png", height: 50),
            ],
          ),
      SizedBox(width: 12,),
          MedicalCard(
            children: [
              Text(
                "PROFILE",
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xff5B6778) ,
                 fontWeight:FontWeight.w700 ,
                ),
              ),
              SizedBox(height: 5),
                            Text(
                "Complete",
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xff0E1A2B) ,
                 fontWeight:FontWeight.w700 ,
                ),
              ),
              SizedBox(height: 4.5
              ),
              Image.asset("images/bar.png", height: 6),
              SizedBox(height: 4),
              Text(
                "86% filled in",
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xff5B6778),
                   fontWeight:FontWeight.w400 ,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
