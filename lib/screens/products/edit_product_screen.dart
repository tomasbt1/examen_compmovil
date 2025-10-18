import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/models/products.dart';
import 'package:solemne3/provider/product_form_provider.dart';
import 'package:solemne3/servicios/product_service.dart';
import 'package:solemne3/widgets/products/form_product.dart';

class EditProductScreen extends StatefulWidget {
  const EditProductScreen({super.key});

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  bool _isSaving = false;

  @override
  Widget build(BuildContext context) {
    final productService = Provider.of<ProductService>(context, listen: false);
    final product = productService.selectProduct ??
        Listado(
          productId: 0,
          productName: '',
          productPrice: 0,
          productImage:
              'https://abravidro.org.br/wp-content/uploads/2015/04/sem-imagem4.jpg',
          productState: '',
        );

    return ChangeNotifierProvider(
      create: (_) => ProductFormProvider(product),
      child: _EditProductBody(
        isSaving: _isSaving,
        onSaveChanged: (value) => setState(() => _isSaving = value),
      ),
    );
  }
}

class _EditProductBody extends StatelessWidget {
  final bool isSaving;
  final Function(bool) onSaveChanged;

  const _EditProductBody({
    required this.isSaving,
    required this.onSaveChanged,
  });

  @override
  Widget build(BuildContext context) {
    final productForm = Provider.of<ProductFormProvider>(context);
    final productService = Provider.of<ProductService>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar Producto'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const FormProduct(),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: isSaving
                  ? null
                  : () async {
                      if (!productForm.isValidForm()) return;

                      onSaveChanged(true);
                      try {
                        await productService.editOrCreateProduct(productForm.product);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Producto actualizado correctamente')),
                        );

                        Navigator.pushReplacementNamed(context, 'list_product');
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
