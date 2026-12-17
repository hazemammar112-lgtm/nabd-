import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String buttonName;
  final Color buttonColor;
  final Color ? buttonColorText;
  const CustomButton({super.key,required this.buttonName ,required this.buttonColor ,this.buttonColorText});

  @override
  Widget build(BuildContext context) {
    return /* Generate a new code Button  */ Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19),
        color: buttonColor ,
      ),
      width: 350,
      height: 54,
      child: Center(
        child: Text(
          buttonName,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight(700),
            color: buttonColorText ?? const Color(0xffFFFFFF),
          ),
        ),
      ),
    );
  }
}
