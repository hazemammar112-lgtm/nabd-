
import 'package:flutter/material.dart';

class CardInfo extends StatelessWidget {
  final String cardName;

  const CardInfo({super.key, required this.cardName});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 83,
      width: double.infinity,
      decoration: BoxDecoration(
        color: cardName == "NFC"
            ? Color(0xff34445F)
            : Color(0xffFFFFFF),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          SizedBox(width: 16),
    
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: cardName == "NFC"
                  ? Color(0xff445067)
                  : Color(0xffE5F4F0),
              borderRadius: BorderRadius.circular(17),
            ),
            child: cardName == "NFC"
                ? Image.asset("assets/nfc.png")
                : Icon(
                    Icons.location_on_outlined,
                    size: 23,
                    color: Color(0xff176B5B),
                  ),
          ),
    
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  cardName == "NFC"
                      ? "NFC tap is on"
                      : "Live GPS locked",
                  style: TextStyle(
                    fontSize: cardName == "NFC" ? 15 : 12,
                    fontWeight: FontWeight.w700,
                    color: cardName == "NFC"
                        ? Color(0xffFFFFFF)
                        : Color(0xff176B5B),
                  ),
                ),
    
                Text(
                  cardName == "NFC"
                      ? "Hold the back of your phone to a"
                      : "El-Gomhoria St., Mansoura",
                  style: TextStyle(
                    fontSize: cardName == "NFC" ? 13 : 14,
                    fontWeight: FontWeight.w700,
                    color: cardName == "NFC"
                        ? Color(0xffC5D0E0)
                        : Color(0xff182230),
                  ),
                ),
    
                Text(
                  cardName == "NFC"
                      ? "responder's device."
                      : "Accuracy 8 m • updated just now",
                  style: TextStyle(
                    fontSize: cardName == "NFC" ? 13 : 11,
                    fontWeight: FontWeight.w400,
                    color: cardName == "NFC"
                        ? Color(0xffC5D0E0)
                        : Color(0xff8A929E),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
