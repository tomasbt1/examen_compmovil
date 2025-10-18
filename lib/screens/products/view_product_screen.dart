import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/models/products.dart';
import 'package:solemne3/servicios/product_service.dart';
import 'package:solemne3/widgets/products/image_product.dart';

class ViewProductScreen extends StatelessWidget {
  const ViewProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productService = Provider.of<ProductService>(context);
    final Listado? product = productService.selectProduct;

    if (product == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Producto'),
        ),
        body: const Center(
          child: Text('No hay producto seleccionado'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(product.productName),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ImageProduct(url: product.productImage),
            const SizedBox(height: 20),
            _productDetail('Nombre', product.productName),
            _productDetail('Precio', '\$${product.productPrice}'),
            _productDetail('Estado', product.productState),
          ],
        ),
      ),
    );
  }

  Widget _productDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
