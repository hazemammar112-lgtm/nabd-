import 'package:flutter/material.dart';
import 'package:nabd_plus/custom_widget/AppButtom.dart';
import 'package:nabd_plus/custom_widget/Edit_healthy.dart';
import 'package:nabd_plus/custom_widget/itemSwicth.dart';
import 'package:nabd_plus/custom_widget/bottom.dart';
import 'package:nabd_plus/screens/SignInScreen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool count = true;
  bool counter = true;
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF4F4F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Settings",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: .w700,
                  color: Color(0xff0E1A2B),
                ),
              ),
              SizedBox(height: 5),
              Container(
                padding: EdgeInsets.all(16),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: Colors.white,
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xff12233F),
                      ),
                      child: Text(
                        "SH",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: .w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Sara Hassan",
                            style: TextStyle(fontSize: 18, fontWeight: .w700),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            "General user ·",
                            style: TextStyle(color: Color(0xff5B6778)),
                          ),
                          Text(
                            "sara.hassan@example.com",
                            style: TextStyle(color: Color(0xff5B6778)),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  child: Column(
                    children: [
                      EditHealth(text1: "Edit health passport"),
                      Divider(color: Color(0xFFE1E5EA)),
                      EditHealth(
                        text1: "Emergency contacts",
                        text2: "2 contacts",
                      ),
                      Divider(color: Color(0xFFE1E5EA)),
                      EditHealth(
                        text1: "Who viewed my data",
                        text2: "Access log",
                      ),
                      Divider(color: Color(0xFFE1E5EA)),
                      SizedBox(height: 5),
                      ItemSwicth(
                        value: count,
                        onChanged: (value) {
                          setState(() {
                            count = value;
                          });
                        },
                        text1: "Notifications",
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 14),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    ItemSwicth(
                      value: counter,
                      onChanged: (value) {
                        setState(() {
                          counter = value;
                        });
                      },
                      text1: "Fingerprint sign-in",
                    ),
                    Divider(color: Color(0xFFE1E5EA)),
                    EditHealth(text1: "Change password"),
                  ],
                ),
              ),
              SizedBox(height: 14),
              InkWell(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => SignInScreen()),
                    (e) => false,
                  );
                },
                child: AppButtom(
                  colorBorder: Colors.white,
                  color: Colors.black,
                  text: "Sign out",
                ),
              ),
              SizedBox(height: 14),
              Center(
                child: Text(
                  "Nabd+ · Version 1.0",
                  style: TextStyle(color: Color(0xff5B6778)),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppNavBar(),
    );
  }
}
