import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/models/category.dart';
import 'package:solemne3/servicios/category_service.dart';
import '../../widgets/categories/card_category.dart';
import '../screen.dart';

class ListCategoryScreen extends StatelessWidget {
  const ListCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryService = Provider.of<CategoryService>(context);

    if (categoryService.isLoading) return const LoadingScreen();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Listado de Categorías'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: categoryService.categories.length,
        itemBuilder: (context, index) {
          final category = categoryService.categories[index];
          return CardCategory(category: category);
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          categoryService.selectCategory = ListadoCategory(
            categoryId: 0,
            categoryName: '',
            categoryState: 'Activa',
          );
          Navigator.pushNamed(context, 'create_category');
        },
      ),
    );
  }
}
