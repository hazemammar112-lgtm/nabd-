import 'package:flutter/material.dart';
import 'package:nabd_plus/Category/ContactCard.dart';
import 'package:nabd_plus/Category/OutlineAddButton.dart';
import 'package:nabd_plus/Category/PrimaryButton.dart';
import 'package:nabd_plus/Category/StepProgressBar.dart';
import 'package:nabd_plus/screens/review_passport.dart';

class EmergencyContacts extends StatelessWidget {
  const EmergencyContacts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const StepProgressBar(currentStep: 2, title: 'Emergency contacts'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    const Text(
                      'Who should we tell?',
                      style: TextStyle(
                        color: Color(0xff12233F),
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'These people are shown to a responder only when it helps, and may be called during an emergency.',
                      style: TextStyle(
                        color: Color(0xff5B6778),
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ContactCard(
                      name: 'Omar Hassan',
                      details: 'Brother · 010 0000 0001',
                      onEdit: () {},
                    ),
                    const SizedBox(height: 12),
                    ContactCard(
                      name: 'Mona Ali',
                      details: 'Mother · 010 0000 0002',
                      onEdit: () {},
                    ),

                    const SizedBox(height: 12),
                    OutlineAddButton(
                      text: '+ Add another contact',
                      onPressed: () {},
                    ),
                    SizedBox(height: 270),

                    PrimaryButton(
                      text: "Continue",
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ReviewPassport(),
                          ),
                        ); 
                      },
                    ),
                    SizedBox(height: 10),
                    Center(child: Text("Back to medical basics")),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
