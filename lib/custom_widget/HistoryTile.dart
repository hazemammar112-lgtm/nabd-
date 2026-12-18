import 'package:flutter/material.dart';

class HistoryTile extends StatelessWidget {
  const HistoryTile({super.key, required this.text1, required this.text2});
  final String text1;
  final String text2;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 17),
      child: Column(
        children: [
          SizedBox(height: 2),
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: Color(0xffFDECEF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.water_drop_outlined,
                  color: Color(0xFFA30D26),
                  fontWeight: .w600,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      text1,
                      style: TextStyle(
                        fontWeight: .w700,
                        fontSize: 15,
                        color: Color(0xff0E1A2B),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      text2,
                      style: TextStyle(
                        fontWeight: .w500,
                        fontSize: 12,
                        color: Color(0xff5B6778),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "1 unit",
                style: TextStyle(
                  // fontSize: ,
                  fontWeight: .w700,
                  color: Color(0xff344256),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
        ],
      ),
    );
  }
}
