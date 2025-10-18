import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/servicios/provider_service.dart';

class ViewProviderScreen extends StatelessWidget {
  const ViewProviderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providerService = Provider.of<ProviderService>(context);
    final provider = providerService.selectProvider;

    if (provider == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Proveedor')),
        body: const Center(child: Text('No hay proveedor seleccionado')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Proveedor'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${provider.providerName} ${provider.providerLastName}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text('Correo: ${provider.providerMail}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('Estado: ${provider.providerState}', style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
