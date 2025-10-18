import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/models/products.dart';
import 'package:solemne3/servicios/product_service.dart';
import 'detail_product.dart';
import 'image_product.dart';
import 'price_product.dart';

class CardProduct extends StatelessWidget {
  final Listado product;
  const CardProduct({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: () {

          final productService = Provider.of<ProductService>(context, listen: false);
          productService.selectProduct = product.copy();
          Navigator.pushNamed(context, 'view_product');
        },
        child: Container(
          margin: const EdgeInsets.only(top: 30, bottom: 10),
          width: double.infinity,
          decoration: _cardDecorations(),
          child: Stack(
            children: [
              Column(
                children: [
                  ImageProduct(url: product.productImage),
                  DetailProduct(productName: product.productName),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: PriceProduct(productPrice: product.productPrice),
                  ),
                ],
              ),

              Positioned(
                top: 10,
                right: 10,
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () {
                        final productService = Provider.of<ProductService>(context, listen: false);
                        productService.selectProduct = product.copy();
                        Navigator.pushNamed(context, 'edit_product');
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _confirmDelete(context),
                    ),
                  ],
                ),
              ),
            ],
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
        content: const Text('¿Deseas eliminar el producto seleccionado?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              final productService = Provider.of<ProductService>(context, listen: false);
              await productService.deleteProduct(product, context);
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
