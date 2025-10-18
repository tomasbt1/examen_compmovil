import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/models/provider.dart';
import 'package:solemne3/servicios/provider_service.dart';
import 'package:solemne3/widgets/providers/card_provider.dart';
import '../screen.dart';

class ListProviderScreen extends StatelessWidget {
  const ListProviderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providerService = Provider.of<ProviderService>(context);

    if (providerService.isLoading) return const LoadingScreen();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Listado de Proveedores'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: providerService.providers.length,
        itemBuilder: (context, index) {
          final provider = providerService.providers[index];
          return GestureDetector(
            onTap: () {
              providerService.selectProvider = provider.copy();
              Navigator.pushNamed(context, 'edit_provider');
            },
            child: CardProvider(provider: provider),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          providerService.selectProvider = ListadoProvider(
            providerId: 0,
            providerName: '',
            providerLastName: '',
            providerMail: '',
            providerState: 'Activo',
          );
          Navigator.pushNamed(context, 'create_provider');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
