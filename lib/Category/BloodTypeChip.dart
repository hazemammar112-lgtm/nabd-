import 'package:flutter/material.dart';

class BloodTypeChip extends StatelessWidget {
  const BloodTypeChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
      
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xffFDE8EB) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected
                ? const Color(0xffC8102E)
                : const Color(0xffE3E8EF),
            width: isSelected ? 2.5: 1.5,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected
                ? const Color(0xffC8102E)
                : const Color(0xff12233F),
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}