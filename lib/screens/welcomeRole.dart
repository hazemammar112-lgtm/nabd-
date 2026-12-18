import 'package:flutter/material.dart';
import 'package:nabd_plus/Category/AccountLinkText.dart';
import 'package:nabd_plus/Category/NabdLogo.dart';
import 'package:nabd_plus/Category/PrimaryButton.dart';
import 'package:nabd_plus/Category/RoleCard.dart';
import 'package:nabd_plus/screens/SignInScreen.dart';
import 'package:nabd_plus/screens/create%20account%20.dart';

class Welcomerole extends StatefulWidget {
  const Welcomerole({super.key});

  @override
  State<Welcomerole> createState() => _WelcomeroleState();
}

class _WelcomeroleState extends State<Welcomerole> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const NabdLogo(
          height: 28,
          textColor: Color(0xff12233F),
          plusColor: Color(0xffC8102E),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Who is using Nabd+?',
              style: TextStyle(
                color: Color(0xff0E1A2B),
                fontSize: 26,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pick the option that fits you. It decides what you see after you sign in.',
              style: TextStyle(
                color: Color(0xff344256),
                fontSize: 14,
                height: 1.4,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 20),
            RoleCard(
              icon: Icons.shield_outlined,
              title: 'General user',
              description:
                  'Patients, bystanders and fitness trainers. Health passport and SOS.',
              isSelected: selectedIndex == 0,
              onTap: () => setState(() => selectedIndex = 0),
            ),
            const SizedBox(height: 10),
            RoleCard(
              icon: Icons.water_drop_outlined,
              title: 'Volunteer donor',
              description: 'Get alerts for blood requests that match you.',
              isSelected: selectedIndex == 1,
              onTap: () => setState(() => selectedIndex = 1),
            ),
            const SizedBox(height: 10),
            RoleCard(
              icon: Icons.add_circle_outline,
              title: 'Healthcare & emergency professional',
              description: 'First responders and hospital staff.',
              isSelected: selectedIndex == 2,
              onTap: () => setState(() => selectedIndex = 2),
            ),
            const SizedBox(height: 10),
            RoleCard(
              icon: Icons.bar_chart,
              title: 'System operator',
              description: 'Platform governance and analytics.',
              isSelected: selectedIndex == 3,
              onTap: () => setState(() => selectedIndex = 3),
            ),
            SizedBox(height: 120),

            PrimaryButton(
              text: 'Continue',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const CreateAccountScreen(),
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.only(top: 9),
              child: AccountLinkText(
                questionText: 'Already have an account?',
                linkText: 'Sign in',
                onLinkTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignInScreen(),
                    ),
                  );
                },
                noteText:
                    'Hospital staff, trainers and operators sign in on the web portal.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
