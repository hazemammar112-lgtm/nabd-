import 'package:flutter/material.dart';
import 'package:nabd_plus/Category/AddChip.dart';
import 'package:nabd_plus/Category/BloodTypeChip.dart';
import 'package:nabd_plus/Category/PrimaryButton.dart';
import 'package:nabd_plus/Category/StepProgressBar.dart';
import 'package:nabd_plus/Category/TagChip.dart';
import 'package:nabd_plus/screens/EmergencyContacts.dart';

class CreatePassport extends StatefulWidget {
  const CreatePassport({super.key});

  @override
  State<CreatePassport> createState() => _CreatePassportState();
}

class _CreatePassportState extends State<CreatePassport> {
  final List<String> bloodTypes = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];
  int selectedBlood = 0;

  List<String> allergies = ['Penicillin', 'Peanuts'];
  List<String> chronic = ['Asthma'];
  List<String> prescriptions = ['Salbutamol inhaler'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const StepProgressBar(currentStep: 1, title: 'Medical basics'),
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

                    const SizedBox(height: 18),
                    const Text(
                      'Allergies',
                      style: TextStyle(
                        color: Color(0xff344256),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final item in allergies)
                          TagChip(
                            label: item,
                            onRemove: () =>
                                setState(() => allergies.remove(item)),
                          ),
                        AddChip(onTap: () {}),
                      ],
                    ),

                    const SizedBox(height: 18),
                    const Text(
                      'Chronic illnesses',
                      style: TextStyle(
                        color: Color(0xff344256),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final item in chronic)
                          TagChip(
                            label: item,
                            onRemove: () =>
                                setState(() => chronic.remove(item)),
                          ),
                        AddChip(onTap: () {}),
                      ],
                    ),

                    const SizedBox(height: 18),
                    const Text(
                      'Active prescriptions',
                      style: TextStyle(
                        color: Color(0xff344256),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final item in prescriptions)
                          TagChip(
                            label: item,
                            onRemove: () =>
                                setState(() => prescriptions.remove(item)),
                          ),
                        AddChip(onTap: () {}),
                      ],
                    ),

                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xffE8F0FB),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.lock_outline,
                            size: 18,
                            color: Color(0xff3B5B8C),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Your passport is stored encrypted. Only the parts your role allows are ever shown in an emergency.',
                              style: TextStyle(
                                color: Color(0xff3B5B8C),
                                fontSize: 12,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: PrimaryButton(
                text: 'Continue',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EmergencyContacts(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
