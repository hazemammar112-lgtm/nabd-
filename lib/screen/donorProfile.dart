import 'package:flutter/material.dart';
import 'package:nabd_plus/custom_widget/HistoryTile.dart';
import 'package:nabd_plus/custom_widget/StatBox.dart';
import 'package:nabd_plus/custom_widget/itemSwicth.dart';
import 'package:nabd_plus/screen/donorregistration.dart';

class DonorProfile extends StatefulWidget {
  const DonorProfile({super.key});

  @override
  State<DonorProfile> createState() => _DonorProfileState();
}

class _DonorProfileState extends State<DonorProfile> {
  bool item = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF4F4F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xffC8102E),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      "YA",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: .w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Youssef Adel",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: .w700,
                          color: Color(0xff0E1A2B),
                        ),
                      ),
                      Text(
                        "Volunteer donor · Blood group O−",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: .w700,
                          color: Color(0xff5B6778),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 18),
              Container(
                padding: EdgeInsets.all(15),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ItemSwicth(
                  value: item,
                  onChanged: (value) {
                    setState(() {
                      item = value;
                    });
                  },
                  text1: "Available for alerts",
                  text2:
                      "Turn off when you can't donate. You\nwon't be notified.",
                ),
              ),

              SizedBox(height: 13),
              Container(
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 16),
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffA8DAD2)),
                  borderRadius: BorderRadius.circular(15),
                  color: Color(0xffE4F5F2),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.gpp_good_outlined,
                      size: 28,
                      color: Color(0xff075E52),
                      fontWeight: .w700,
                    ),
                    SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Eligible to donate now",
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xff075E52),
                            fontWeight: .w900,
                          ),
                        ),
                        Text(
                          "Last donation 112 days ago. Cooldown is\nover.",
                          style: TextStyle(color: Color(0xff075E52)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                
                  children: [
                    StatBox(text1: "6", text2: "Donations\n"),
                    SizedBox(width: 10),
                    StatBox(text1: "112", text2: "Days since\nlast"),
                    SizedBox(width: 10),
                    StatBox(text1: "90%", text2: "Response rate"),
                  ],
                  // ),
                ),
              ),
              SizedBox(height: 16),
              Text(
                "DONATION HISTORY",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: .w700,
                  color: Color(0xff5B6778),
                ),
              ),
              SizedBox(height: 10),
              Container(
                padding: EdgeInsets.symmetric(vertical: 13),
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffE3E8EE)),
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    HistoryTile(
                      text1: "Mansoura University Hospital",
                      text2: "4 Aug 2026",
                    ),
                    Divider(color: Color.fromARGB(255, 212, 216, 220)),
                    HistoryTile(
                      text1: "Mansoura International Hospital",
                      text2: "11 Mar 2026",
                    ),
                    Divider(color: Color.fromARGB(255, 212, 216, 220)),
                    HistoryTile(
                      text1: "Mansoura University Hospital",
                      text2: "2 Nov 2025",
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(20),
                width: double.infinity,
                height: 75,
                decoration: BoxDecoration(
                  color: const Color(0xffD20D35),
                  borderRadius: BorderRadius.circular(25),
                ),

                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => DonorScreen()),
                    );
                  },

                  child: Padding(
                    padding: const EdgeInsets.only(left: 50.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.volunteer_activism,
                          size: 30,
                          color: Colors.white,
                        ),
                        SizedBox(width: 15),
                        Text(
                          'Become a Donor',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: .w700,
                            color: Colors.white,
                          ),
                        ),
                        Spacer(),
                        Icon(Icons.arrow_forward_ios, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
