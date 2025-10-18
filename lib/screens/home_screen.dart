import 'package:flutter/material.dart';
import 'package:solemne3/widgets/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('¡Bienvenido!'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Button(textButton: 'Categorias', pathButton: 'list_category'),
            SizedBox(height: 10),
            Button(textButton: 'Proveedores', pathButton: 'list_provider'),
            SizedBox(height: 10),
            Button(textButton: 'Productos', pathButton: 'list_product'),
          ],
        ),
      ),
    );
  }
}
