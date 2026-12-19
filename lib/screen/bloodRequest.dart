import 'package:flutter/material.dart';
import 'package:nabd_plus/custom_widget/AppButtom.dart';
import 'package:nabd_plus/custom_widget/CheckItem.dart';
import 'package:nabd_plus/custom_widget/StatBox.dart';
import 'package:nabd_plus/screens/bottom_nav_bar_screen.dart';

class BloodRequest extends StatelessWidget {
  const BloodRequest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF4F4F5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.only(left: 25, top: 65),

              width: double.infinity,
              height: 240,
              decoration: BoxDecoration(
                color: Color(0xffC8102E),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 5,
                        ),
                        width: 220,
                        decoration: BoxDecoration(
                          color: Color(0xffD63855),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "URGENT BLOOD REQUEST",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: .w700,
                          ),
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.schedule, size: 18, color: Colors.white),
                      SizedBox(width: 5),
                      Text(
                        "Respond in 02:30",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: .w700,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 14),
                  Row(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            SizedBox(height: 16),
                            Text(
                              "NEEDED",
                              style: TextStyle(
                                color: Color(0xff5B6778),
                                fontWeight: .w700,
                                fontSize: 12,
                              ),
                            ),
                            Image.asset("assets/OC.png", height: 55),
                          ],
                        ),
                      ),
                      SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "2 units needed",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: .w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "A patient is on the way to the ER.",
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Color(0xffE3E8EE)),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(color: Color(0xffE8EEF8)),
                            color: Color(0xffE8EEF5),
                          ),
                          child: Icon(Icons.domain, color: Color(0xff1E3A5F)),
                        ),
                        SizedBox(width: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Mansoura University Hospital",
                              style: TextStyle(
                                fontWeight: .w700,
                                fontSize: 18,
                                color: Color(0xff0E1A2B),
                              ),
                            ),
                            Text(
                              "Verified request · Emergency ward",
                              style: TextStyle(color: Color(0xff5B6778)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: 90,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        StatBox(text1: "2.4 km", text2: "Away"),
                        SizedBox(width: 10),
                        StatBox(text1: "9 min", text2: "By car"),
                        SizedBox(width: 10),
                        StatBox(text1: "94%", text2: "Match"),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 17, vertical: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Color(0xffE3E8EE)),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Why you",
                          style: TextStyle(
                            fontWeight: .w700,
                            color: Color(0xff0E1A2B),
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(height: 5),
                        CheckItem(text: "Your blood group is compatible"),
                        SizedBox(height: 5),
                        CheckItem(text: "You are the closest eligible donor"),
                        SizedBox(height: 5),
                        CheckItem(text: "Last donation was 112 days ago"),
                      ],
                    ),
                  ),
                  SizedBox(height: 170),
                  AppButtom(
                    colorBorder: Color(0xffC8102E),
                    color: Colors.white,
                    text: "I can donate now",
                  ),
                  SizedBox(height: 10),
                  InkWell(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BottomNavBar(),
                        ),
                        (e) => false,
                      );
                    },
                    child: AppButtom(
                      colorBorder: Colors.white,
                      color: Color(0xff0E1A2B),
                      text: "Can't make it",
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
