import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/provider/login_form_provider.dart';
import 'package:solemne3/servicios/auth_service.dart';
import 'package:solemne3/ui/input_decoration.dart';

class LoginForm extends StatelessWidget {
  final String textButton;
  final String pathButton;
  final int loginRegister;

  const LoginForm({
    super.key,
    required this.textButton,
    required this.pathButton,
    required this.loginRegister,
  });

  @override
  Widget build(BuildContext context) {
    final loginForm = Provider.of<LoginFormProvider>(context);

    return Form(
      key: loginForm.formkey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          // Usuario
          TextFormField(
            autocorrect: false,
            keyboardType: TextInputType.text,
            decoration: InputDecorations.authInputDecoration(
              hinText: 'Ingrese su usuario',
              labelText: 'Usuario',
              prefixIcon: Icons.people,
            ),
            onChanged: (value) => loginForm.email = value,
            validator: (value) {
              // Solo valida que no esté vacío
              return (value != null && value.isNotEmpty)
                  ? null
                  : 'El usuario no puede estar vacío';
            },
          ),
          const SizedBox(height: 30),

          // Contraseña
          TextFormField(
            autocorrect: false,
            obscureText: true,
            keyboardType: TextInputType.text,
            decoration: InputDecorations.authInputDecoration(
              hinText: 'Ingrese su contraseña',
              labelText: 'Password',
              prefixIcon: Icons.lock_outline,
            ),
            onChanged: (value) => loginForm.password = value,
            validator: (value) {
              return (value != null && value.length > 4)
                  ? null
                  : 'La contraseña no puede estar vacía o ser de menos de 4 caractéres';
            },
          ),
          const SizedBox(height: 30),

          // Botón login/register
          MaterialButton(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            disabledColor: Colors.grey,
            color: Colors.blueGrey,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 10),
              child: Text(textButton, style: const TextStyle(color: Colors.white)),
            ),
            elevation: 0,
            onPressed: loginForm.isLoading
                ? null
                : () async {
                    FocusScope.of(context).unfocus();
                    final authService = Provider.of<AuthServices>(
                      context,
                      listen: false,
                    );
                    if (!loginForm.isValidForm()) return;

                    loginForm.isLoading = true;

                    if (loginRegister == 1) {
                      // Login
                      final String? errorMessage = await authService.login(
                        loginForm.email,
                        loginForm.password,
                      );
                      if (errorMessage == null) {
                        Navigator.pushNamed(context, pathButton);
                      } else {
                        print(errorMessage);
                      }
                    } else {
                      // Registro
                      final String? errorMessage = await authService.createUser(
                        loginForm.email,
                        loginForm.password,
                      );
                      if (errorMessage == null) {
                        Navigator.pushNamed(context, pathButton);
                      } else {
                        print(errorMessage);
                      }
                    }

                    loginForm.isLoading = false;
                  },
          ),
        ],
      ),
    );
  }
}
