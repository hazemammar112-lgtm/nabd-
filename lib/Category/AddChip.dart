import 'package:flutter/material.dart';

class AddChip extends StatelessWidget {
  const AddChip({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xffFDE8EB),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xffC8102E)),
        ),
        child: const Text(
          '+ Add',
          style: TextStyle(
            color: Color(0xffC8102E),
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}