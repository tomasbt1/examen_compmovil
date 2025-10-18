import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/provider/category_form_provider.dart';
import 'package:solemne3/ui/input_decoration.dart';

class FormCategory extends StatelessWidget {
  const FormCategory({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryForm = Provider.of<CategoryFormProvider>(context);
    final category = categoryForm.category;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        padding: const EdgeInsets.all(10),
        width: double.infinity,
        decoration: _containerDecoration(),
        child: Form(
          key: categoryForm.formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: TextFormField(
            initialValue: category.categoryName,
            onChanged: (value) => category.categoryName = value,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'El nombre de la categoría es obligatorio';
              }
              return null;
            },
            decoration: InputDecorations.authInputDecoration(
              hinText: 'Nombre de la categoría',
              labelText: 'Nombre',
            ),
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
