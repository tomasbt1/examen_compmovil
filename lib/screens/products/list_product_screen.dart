import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/models/products.dart';
import 'package:solemne3/widgets/products/card_product.dart';
import 'package:solemne3/servicios/product_service.dart';
import '../screen.dart';

class ListProductScreen extends StatelessWidget {
  const ListProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productService = Provider.of<ProductService>(context);

    if (productService.isLoading) return const LoadingScreen();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Listado de Productos'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: productService.products.length,
        itemBuilder: (context, index) {
          final product = productService.products[index];
          return GestureDetector(
            onTap: () {
              productService.selectProduct = product.copy();
              Navigator.pushNamed(context, 'edit_product');
            },
            child: CardProduct(product: product),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {

          productService.selectProduct = Listado(
            productId: 0,
            productName: '',
            productPrice: 0,
            productImage:
                'https://abravidro.org.br/wp-content/uploads/2015/04/sem-imagem4.jpg',
            productState: '',
          );

          Navigator.pushNamed(context, 'create_product');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
