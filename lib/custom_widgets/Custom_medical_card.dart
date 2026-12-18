
import 'package:flutter/material.dart';

class MedicalCard extends StatelessWidget {
  final List<Widget> children;
  final bool isSelected;
  final VoidCallback onTap;

  const MedicalCard({
    super.key,
    required this.children,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(17),
      onTap: onTap,
      child: Container(
        width: 169,
        height: 103,
        padding: EdgeInsets.only(
          left: 17,
          right: 17,
          top: 15,
          bottom: 13.5,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? Color(0xffFCE8EB)
              : Color(0xffFFFFFF),
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }
}

class CustomMedicalCards extends StatefulWidget {
  const CustomMedicalCards({super.key});

  @override
  State<CustomMedicalCards> createState() => _CustomMedicalCardsState();
}

class _CustomMedicalCardsState extends State<CustomMedicalCards> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          MedicalCard(
            isSelected: selectedIndex == 0,
            onTap: () {
              setState(() {
                selectedIndex = 0;
              });
            },
            children: [
              Text(
                "BLOOD GROUP",
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xff5B6778),
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 5),
              Image.asset("assets/bloodtype.png", height: 50),
            ],
          ),

          SizedBox(width: 12),

          MedicalCard(
            isSelected: selectedIndex == 1,
            onTap: () {
              setState(() {
                selectedIndex = 1;
              });
            },
            children: [
              Text(
                "PROFILE",
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xff5B6778),
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 5),
              Text(
                "Complete",
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xff0E1A2B),
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 4.5),
              Image.asset("assets/bar.png", height: 6),
              SizedBox(height: 4),
              Text(
                "86% filled in",
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xff5B6778),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
