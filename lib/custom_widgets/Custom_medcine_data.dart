import 'package:flutter/material.dart';

class CustomMedcineData {
  final String text;
  final String c1text;
  final Color c1textcolor;
  final Color c1color;
  final String? c2text;

  const CustomMedcineData({
    required this.text,
    required this.c1text,
    required this.c1textcolor,
    required this.c1color,
    this.c2text,
  });
}

List<CustomMedcineData> AllCustomMedcineData = [
  CustomMedcineData(
    text: "Allergies",
    c1text: "Penicillin",
    c1textcolor: Color(0xffA30D26),
    c1color: Color(0xffFCECEF),
    c2text: "Peanuts",
  ),

  CustomMedcineData(
    text: "Chronic conditions",
    c1text: "Asthma",
    c1textcolor: Color(0xff29496F),
    c1color: Color(0xffEAF1FA),
  ),

  CustomMedcineData(
    text: "Active prescriptions",
    c1text: "Salbutamol inhaler",
    c1textcolor: Color(0xff29496F),
    c1color: Color(0xffEAF1FA),
  ),

  CustomMedcineData(
    text: "Emergency contacts",
    c1text: "Omar Hassan · Brother",
    c1textcolor: Color(0xff267A68),
    c1color: Color(0xffE5F5F0),
    c2text: "Mona Ali · Mother",
  ),
];