import 'package:flutter/material.dart';

class LoginContainer2 extends StatelessWidget {
  const LoginContainer2({super.key});

  @override
  Widget build(BuildContext context) {
    final sizeScreen = MediaQuery.of(context).size;

    return Container(
      width: double.infinity,
      height: sizeScreen.height * 0.4, 
      color: const Color.fromARGB(255, 90, 177, 248), 
    );
  }
}
