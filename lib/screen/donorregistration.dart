import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nabd_plus/custom_widget/AppButtom.dart';
import 'package:nabd_plus/custom_widget/Validator.dart';
import 'package:nabd_plus/custom_widget/customTextFrom.dart';
import 'package:nabd_plus/custom_widget/itemSwicth.dart';

class DonorScreen extends StatefulWidget {
  const DonorScreen({super.key});

  @override
  State<DonorScreen> createState() => _DonorScreenState();
}

class _DonorScreenState extends State<DonorScreen> {
  bool count = true;
  final fromkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF4F4F5),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0),
          child: SingleChildScrollView(
            child: Form(
              key: fromkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.only(
                          left: 18,
                          top: 12,
                          bottom: 12,
                          right: 9,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: Color(0xffE3E8EE)),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Center(
                              child: InkWell(
                                onTap: () {},
                                child: Icon(Icons.arrow_back_ios),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Become a donor",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: .w700,
                              color: Color(0xff0E1A2B),
                            ),
                          ),
                          Text(
                            "Volunteer donor · Step 1 of 1",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: .w700,
                              color: Color(0xff5B6778),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 25),
                  Text(
                    "Tell us the basics so we only match you to requests\nyou can donate to.",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: .w500,
                      color: Color(0xff344256),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Blood group",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: .w700,
                      color: Color(0xff344256),
                    ),
                  ),
                  SizedBox(height: 8),
                  EnterDate(
                    hintText: "A+ · from your passport",
                    color: Color(0xff0E1A2B),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Change it in your health passport.",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: .w400,
                      color: Color(0xff5B6778),
                    ),
                  ),
                  SizedBox(height: 13),
                  Text(
                    "Date of birth",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: .w700,
                      color: Color(0xff344256),
                    ),
                  ),
                  SizedBox(height: 8),
                  EnterDate(
                    hintText: "14 / 03 / 2001",
                    color: Color(0xff0E1A2B),
                    keyboard: TextInputType.datetime,
                    validator: valitadetime,
                  ),
                  SizedBox(height: 14),
                  Text(
                    "Weight (kg)",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: .w700,
                      color: Color(0xff344256),
                    ),
                  ),
                  SizedBox(height: 8),
                  EnterDate(
                    hintText: "68",
                    color: Color(0xff0E1A2B),
                    keyboard: TextInputType.number,
                    validator: valitadeWeight,
                  ),
                  SizedBox(height: 14),
                  Text(
                    "Last blood donation",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: .w700,
                      color: Color(0xff344256),
                    ),
                  ),
                  SizedBox(height: 8),
                  EnterDate(
                    hintText: "Never donated",
                    color: Color(0xff8A95A5),
                  ),
                  SizedBox(height: 8),

                  Text(
                    "Used to work out when you can donate again.",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: .w400,
                      color: Color(0xff5B6778),
                    ),
                  ),
                  SizedBox(height: 13),
                  ItemSwicth(
                    value: count,
                    onChanged: (value) {
                      setState(() {
                        count = value;
                      });
                    },
                    text: "Alerts within 10 km, matched to your\nblood group.",
                  ),
                  SizedBox(height: 70),
                  InkWell(
                    onTap: () {
                      if (fromkey.currentState!.validate()) {}
                    },
                    child: AppButtom(
                      colorBorder: Color(0xffC8102E),
                      color: Colors.white,
                      text: "Register as donor",
                    ),
                  ),
                  SizedBox(height: 11),
                  Center(
                    child: Text(
                      "The blood bank checks your eligibility again when you arrive.",
                      style: TextStyle(fontSize: 12, color: Color(0xff5B6778)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
