import 'package:flutter/material.dart';
import 'package:solemne3/widgets/widgets.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 193, 219, 241),
      body: Center(
        child: LoginAreaForm(
          textTile: 'Registro',
          textButton: 'Registrarse',
          pathButton: 'login',
          loginRegister: 2,
          textFinalButton: 'Tienes una cuenta? Accede',
          path: 'login',
        ),
      ),
    );
  }
}
