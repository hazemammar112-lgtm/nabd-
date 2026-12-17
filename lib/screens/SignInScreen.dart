import 'package:flutter/material.dart';
import 'package:nabd_plus/Category/AccountLinkText.dart';
import 'package:nabd_plus/Category/AppTextfield.dart';
import 'package:nabd_plus/Category/NabdLogo.dart';
import 'package:nabd_plus/Category/PrimaryButton.dart';
import 'package:nabd_plus/Category/RoleInfoCard.dart';
import 'package:nabd_plus/Category/SecondaryButton.dart';
import 'package:nabd_plus/screens/create%20account%20.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xff12233F),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    NabdLogo(height: 45),
                    SizedBox(height: 16),
                    Text(
                      'Every second counts.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Your medical identity, ready when someone needs it.',
                      style: TextStyle(
                        color: Color(0xffC5D0E0),
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 16),
                            RoleInfoCard(
                              label: 'Signing in as',
                              role: 'General user',
                              onChange: () => Navigator.of(context).pop(),
                            ),
                            const SizedBox(height: 18),
                            const AppTextField(
                              label: 'Email',
                              hint: 'sara.hassan@example.com',
                              keyboardType: TextInputType.emailAddress,
                            ),
                            const SizedBox(height: 14),
                            const AppTextField(
                              label: 'Password',
                              hint: '••••••••••',
                              obscureText: true,
                            ),
                            const SizedBox(height: 10),
                            Align(
                              alignment: Alignment.centerRight,
                              child: GestureDetector(
                                onTap: () {},
                                child: const Text(
                                  'Forgot password?',
                                  style: TextStyle(
                                    color: Color(0xffC8102E),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),

                            PrimaryButton(text: 'Sign in', onPressed: () {}),
                            SizedBox(height: 20,),
                            SecondaryButton(
                              text: 'Use fingerprint',
                              icon: Icons.fingerprint,
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),
                    AccountLinkText(
                      questionText: 'New to Nabd+?',
                      linkText: 'Create your health passport',
                      onLinkTap: () {
                         Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) =>  CreateAccountScreen()),
    );
                      },
                      noteText:
                          'Hospital staff, trainers and operators sign in on the web portal.',
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
