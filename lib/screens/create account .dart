import 'package:flutter/material.dart';
import 'package:nabd_plus/Category/AccountLinkText.dart';
import 'package:nabd_plus/Category/AppTextfield.dart';
import 'package:nabd_plus/Category/PrimaryButton.dart';
import 'package:nabd_plus/Category/RoleInfoCard.dart';
import 'package:nabd_plus/Category/StepProgressBar.dart';
import 'package:nabd_plus/screens/SignInScreen.dart';
import 'package:nabd_plus/screens/create_passport.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

bool agreed = true;

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xffF5F7FA),
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: InkWell(
            onTap: () => Navigator.of(context).pop(),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: const Color(0xffE3E8EF)),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 16,
                color: Color(0xff12233F),
              ),
            ),
          ),
        ),
        leadingWidth: 52,
        title: const Padding(
          padding: EdgeInsets.only(left: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Create account',
                style: TextStyle(
                  color: Color(0xff12233F),
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'Step 1 · Your details',
                style: TextStyle(color: Color(0xff5B6778), fontSize: 11),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      RoleInfoCard(
                        label: 'Creating account as',
                        role: 'General user',
                        onChange: () => Navigator.of(context).pop(),
                      ),
                      const SizedBox(height: 18),
                      const AppTextField(
                        label: 'Full name',
                        hint: 'Sara Hassan',
                      ),
                      const SizedBox(height: 14),
                      const AppTextField(
                        label: 'Email',
                        hint: 'sara.hassan@example.com',
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 14),
                      const AppTextField(
                        label: 'Mobile number',
                        hint: '+20 10 0000 0000',
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 14),
                      const AppTextField(
                        label: 'Password',
                        hint: '••••••••••',
                        obscureText: true,
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'At least 8 characters, with a number.',
                        style: TextStyle(
                          color: Color(0xff5B6778),
                          fontSize: 11,
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 20,
                            width: 20,
                            child: Checkbox(
                              value: agreed,
                              onChanged: (v) =>
                                  setState(() => agreed = v ?? false),
                              activeColor: const Color(0xffC8102E),
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              side: const BorderSide(
                                color: Color(0xffC5D0E0),
                                width: 1.5,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              'I agree to the terms and understand how my health data is shared, by role and only for a short time.',
                              style: TextStyle(
                                color: Color(0xff344256),
                                fontSize: 12,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
              PrimaryButton(
                text: 'Create account',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CreatePassport(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              AccountLinkText(
                questionText: 'Already have an account?',
                linkText: 'Sign in',
                onLinkTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignInScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),



              
            ],
          ),
        ),
      ),
    );
  }
}
