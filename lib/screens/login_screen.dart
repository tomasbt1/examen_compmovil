import 'package:flutter/material.dart';
import 'package:solemne3/widgets/widgets.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 193, 219, 241),
      body: Center(
        child: LoginAreaForm(
          textTile: 'Login',
          textButton: 'Ingresar',
          pathButton: 'home',
          loginRegister: 1,
          textFinalButton: 'No tienes una cuenta? Registrate.',
          path: 'register',
        ),
      ),
    );
  }
}
