import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/provider/provider_form_provider.dart';
import 'package:solemne3/ui/input_decoration.dart';

class FormProvider extends StatelessWidget {
  const FormProvider({super.key});

  @override
  Widget build(BuildContext context) {
    final providerForm = Provider.of<ProviderFormProvider>(context);
    final provider = providerForm.provider;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        padding: const EdgeInsets.all(10),
        width: double.infinity,
        decoration: _containerDecoration(),
        child: Form(
          key: providerForm.formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              TextFormField(
                initialValue: provider.providerName,
                onChanged: (value) => provider.providerName = value,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Nombre obligatorio';
                  return null;
                },
                decoration: InputDecorations.authInputDecoration(
                  hinText: 'Nombre',
                  labelText: 'Nombre',
                ),
              ),
              TextFormField(
                initialValue: provider.providerLastName,
                onChanged: (value) => provider.providerLastName = value,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Apellido obligatorio';
                  return null;
                },
                decoration: InputDecorations.authInputDecoration(
                  hinText: 'Apellido',
                  labelText: 'Apellido',
                ),
              ),
              TextFormField(
                initialValue: provider.providerMail,
                onChanged: (value) => provider.providerMail = value,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Correo obligatorio';
                  if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) return 'Correo inválido';
                  return null;
                },
                decoration: InputDecorations.authInputDecoration(
                  hinText: 'correo@correo.cl',
                  labelText: 'Correo',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

BoxDecoration _containerDecoration() => const BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.only(
    bottomLeft: Radius.circular(25),
    bottomRight: Radius.circular(25),
  ),
  boxShadow: [
    BoxShadow(color: Colors.black26, offset: Offset(0, 5), blurRadius: 10),
  ],
);
