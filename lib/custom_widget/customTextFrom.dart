import 'package:flutter/material.dart';

class EnterDate extends StatelessWidget {
  const EnterDate({
    super.key,
    required this.hintText,
    required this.color,
    this.keyboard, this.validator,
  });
  final String hintText;
  final Color color;
  final TextInputType? keyboard;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator ,
      keyboardType: keyboard,
      cursorColor: Colors.grey,
      style: TextStyle(color: Colors.black, fontWeight: .w700),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Color(0xffCBD3DE)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Color(0xffCBD3DE)),
        ),
        hintText: hintText,

        hintStyle: TextStyle(fontSize: 16, fontWeight: .w500, color: color),
      ),
    );
  }
}
