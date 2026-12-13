import 'package:flutter/material.dart';
import 'package:nabd_plus/Category/NabdLogo.dart';

class Welcomerole extends StatelessWidget    {
  const Welcomerole({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:NabdLogo(),
        centerTitle: true,
      )
    );
  }
}
