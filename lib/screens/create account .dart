import 'package:flutter/material.dart';
import 'package:nabd_plus/Category/AccountLinkText.dart';
import 'package:nabd_plus/Category/PrimaryButton.dart';

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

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
                style: TextStyle(
                  color: Color(0xff5B6778),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
      body:SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              // الجزء القابل للسكرول (الكارت + الحقول)
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),

                      // الكارت: Creating account as ... Change
                    
                      const SizedBox(height: 6),
                      const Text(
                        'At least 8 characters, with a number.',
                        style: TextStyle(
                          color: Color(0xff5B6778),
                          fontSize: 11,
                        ),
                      ),

                      // مكان الـ Checkbox (لسه ما عملناه)
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
















              

              // 3) الزرار والسطر اللي تحته (ثابتين في آخر الصفحة)
              PrimaryButton(text: 'Create account', onPressed: () {}),
              const SizedBox(height: 12),
              AccountLinkText(
                questionText: 'Already have an account?',
                linkText: 'Sign in',
                onLinkTap: () {},
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
   