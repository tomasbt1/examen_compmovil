import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/servicios/category_service.dart';

class ViewCategoryScreen extends StatelessWidget {
  const ViewCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryService = Provider.of<CategoryService>(context);
    final category = categoryService.selectCategory;

    if (category == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Categoría')),
        body: const Center(child: Text('No hay categoría seleccionada')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Visualizar Categoría'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ID: ${category.categoryId}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Text(
              'Nombre: ${category.categoryName}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Text(
              'Estado: ${category.categoryState}',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
