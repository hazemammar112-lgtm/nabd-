import 'package:flutter/material.dart';
import 'package:nabd_plus/Category/BloodTypeChip.dart';
import 'package:nabd_plus/Category/StepProgressBar.dart';

class CreatePassport extends StatefulWidget {
  const CreatePassport({super.key});

  @override
  State<CreatePassport> createState() => _CreatePassportState();
}

class _CreatePassportState extends State<CreatePassport> {
  final List<String> bloodTypes = [
    'A+', 'A-', 'B+', 'B-',
    'AB+', 'AB-', 'O+', 'O-',
  ];
  int selectedBlood = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const StepProgressBar(
              currentStep: 1,
              title: 'Medical basics',
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    const Text(
                      'Create your health passport',
                      style: TextStyle(
                        color: Color(0xff12233F),
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Blood group',
                      style: TextStyle(
                        color: Color(0xff344256),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    GridView.count(
                      crossAxisCount: 4,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 5,
                      mainAxisSpacing: 7,
                      childAspectRatio: 1.7,
                      children: List.generate(bloodTypes.length, (index) {
                        return BloodTypeChip(
                          label: bloodTypes[index],
                          isSelected: selectedBlood == index,
                          onTap: () => setState(() => selectedBlood = index),
                        );
                      }),
                    ),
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