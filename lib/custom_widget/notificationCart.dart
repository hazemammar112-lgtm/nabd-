import 'package:flutter/material.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.colorbord,
    required this.icon,
    required this.colorICon,
    required this.text1,
    required this.text2,
    required this.history,
    this.contanier = true,
  });

  final Color colorbord;
  final IconData icon;
  final Color colorICon;
  final String text1;
  final String text2;
  final String history;
  final bool contanier;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colorbord,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: colorICon, fontWeight: .w600),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text1,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: .w700,
                    color: Color(0xff0E1A2B),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(text2, style: TextStyle(color: Color(0xff344256))),
                SizedBox(height: 4),
                Text(history, style: TextStyle(color: Color(0xff5B6778))),
              ],
            ),
          ),
          if (contanier)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: Color(0xffC8102E),
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
