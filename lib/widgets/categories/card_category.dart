import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/models/category.dart';
import 'package:solemne3/servicios/category_service.dart';

class CardCategory extends StatelessWidget {
  final ListadoCategory category;
  const CardCategory({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final name = category.categoryName.isNotEmpty ? category.categoryName : 'Sin nombre';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: () {

          final categoryService = Provider.of<CategoryService>(context, listen: false);
          categoryService.selectCategory = category.copy();
          Navigator.pushNamed(context, 'view_category');
        },
        child: Container(
          margin: const EdgeInsets.only(top: 30, bottom: 10),
          width: double.infinity,
          decoration: _cardDecorations(),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text(
                  name,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                Row(
                  children: [

                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () {
                        final categoryService = Provider.of<CategoryService>(context, listen: false);
                        categoryService.selectCategory = category.copy();
                        Navigator.pushNamed(context, 'edit_category');
                      },
                    ),

                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _confirmDelete(context),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: const Text('¿Deseas eliminar la categoría seleccionada?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              final categoryService = Provider.of<CategoryService>(context, listen: false);
              await categoryService.deleteCategory(category, context);
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}

BoxDecoration _cardDecorations() => BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(25),
      boxShadow: const [
        BoxShadow(color: Colors.black26, offset: Offset(0, 5), blurRadius: 10),
      ],
    );
