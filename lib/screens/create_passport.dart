import 'package:flutter/material.dart';
import 'package:nabd_plus/Category/StepProgressBar.dart';

class CreatePassport extends StatelessWidget {
  const CreatePassport({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
         
          children: [
            const StepProgressBar(currentStep: 1),
           
          ],
        ),
      ),
    );
  }
}
