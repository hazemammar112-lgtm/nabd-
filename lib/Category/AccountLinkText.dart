import 'package:flutter/material.dart';

class AccountLinkText extends StatelessWidget {
  const AccountLinkText({
    super.key,
    required this.questionText,
    required this.linkText,
    required this.onLinkTap,
    this.noteText,
  });

  final String questionText;
  final String linkText;
  final VoidCallback onLinkTap;
  final String? noteText;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              questionText,
              style: const TextStyle(
                color: Color(0xff344256),
                fontSize: 14,
              ),
            ),
            const SizedBox(width: 6),
            GestureDetector(
              onTap: onLinkTap,
              child: Text(
                linkText,
                style: const TextStyle(
                  color: Color(0xffC8102E),
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        if (noteText != null) ...[
          const SizedBox(height: 10),
          Text(
            noteText!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xff5B6778),
              fontSize: 11,
              height: 1.4,
            ),
          ),
        ],
      ],
    );
  }
}