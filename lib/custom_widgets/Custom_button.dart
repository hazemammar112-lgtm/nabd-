
import 'package:flutter/material.dart';
import 'package:nabd_plus/screens/All_screen_path.dart';

class CustomButton extends StatelessWidget {
  final String buttonName;
  final Color buttonColor;
  final Color? buttonColorText;

  const CustomButton({
    super.key,
    required this.buttonName,
    required this.buttonColor,
    this.buttonColorText,
  });

  @override
  Widget build(BuildContext context) {
    /* Generate a new code Button */
    return InkWell(
onTap: () {
  if (buttonName == "Generate a new code") {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => EmergencyQrScreen(),
      ),
    );
  }
},
      borderRadius: BorderRadius.circular(19),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(19),
          color: buttonColor,
        ),
        width: 350,
        height: 54,
        child: Center(
          child: Text(
            buttonName,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: buttonColorText ?? const Color(0xffFFFFFF),
            ),
          ),
        ),
      ),
    );
  }
}
