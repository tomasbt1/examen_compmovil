import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/models/category.dart';
import 'package:solemne3/provider/category_form_provider.dart';
import 'package:solemne3/servicios/category_service.dart';
import 'package:solemne3/widgets/categories/form_category.dart';

class EditCategoryScreen extends StatefulWidget {
  const EditCategoryScreen({super.key});

  @override
  State<EditCategoryScreen> createState() => _EditCategoryScreenState();
}

class _EditCategoryScreenState extends State<EditCategoryScreen> {
  bool _isSaving = false;

  @override
  Widget build(BuildContext context) {
    final categoryService = Provider.of<CategoryService>(context, listen: false);
    final category = categoryService.selectCategory ??
        ListadoCategory(
          categoryId: 0,
          categoryName: '',
          categoryState: 'Activa',
        );

    return ChangeNotifierProvider(
      create: (_) => CategoryFormProvider(category),
      child: _EditCategoryBody(
        isSaving: _isSaving,
        onSaveChanged: (value) => setState(() => _isSaving = value),
      ),
    );
  }
}

class _EditCategoryBody extends StatelessWidget {
  final bool isSaving;
  final Function(bool) onSaveChanged;

  const _EditCategoryBody({
    required this.isSaving,
    required this.onSaveChanged,
  });

  @override
  Widget build(BuildContext context) {
    final categoryForm = Provider.of<CategoryFormProvider>(context);
    final categoryService = Provider.of<CategoryService>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar Categoría'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const FormCategory(),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: isSaving
                  ? null
                  : () async {
                      if (!categoryForm.isValidForm()) return;

                      onSaveChanged(true);
                      try {
                        await categoryService.editOrCreateCategory(categoryForm.category);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Categoría actualizada correctamente')),
                        );

                        Navigator.pushReplacementNamed(context, 'list_category');
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Error al guardar: $e')),
                        );
                      } finally {
                        onSaveChanged(false);
                      }
                    },
              child: Text(isSaving ? 'Guardando...' : 'Guardar'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
