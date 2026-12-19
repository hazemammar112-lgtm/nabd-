import 'package:flutter/material.dart';
import 'package:nabd_plus/screen/notifications.dart';

class CustomShowQr extends StatelessWidget {
  const CustomShowQr({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            color: Color(0xff12233F),
          ),
          height: 88,
          child: Padding(
            padding: const EdgeInsets.all(13.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: Color(0xffFFFFFF),
                    image: DecorationImage(
                      image: AssetImage("assets/Icon.png"),
                    ),
                  ),
                  height: 56,
                  width: 56,
                ),
                SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Show emergency QR",
                      style: TextStyle(
                        color: Color(0xffFFFFFF),
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ), // TextStyle
                    ), // Text

                    Text(
                      "Opaque token. No medical data\nstored on it.",
                      style: TextStyle(
                        color: Color(0xffC5D0E0),
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ), // TextStyle
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ), // Text
                  ],
                ),
                SizedBox(width: 14),
                Icon(Icons.chevron_right, color: Color(0xffE3E8EE)),
              ],
            ),
          ),
        ),
        SizedBox(width: 12),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Notifications()),
            );
          },
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(Icons.notifications, size: 36, color: Color(0xff12233F)),
              Positioned(
                right: -4,
                top: -4,
                child: Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    "2",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
