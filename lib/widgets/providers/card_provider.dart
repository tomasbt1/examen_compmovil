import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/models/provider.dart';
import 'package:solemne3/servicios/provider_service.dart';

class CardProvider extends StatelessWidget {
  final ListadoProvider provider;
  const CardProvider({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {

        final providerService = Provider.of<ProviderService>(context, listen: false);
        providerService.selectProvider = provider.copy();
        Navigator.pushNamed(context, 'view_provider');
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          margin: const EdgeInsets.only(top: 20, bottom: 10),
          width: double.infinity,
          decoration: _cardDecoration(),
          padding: const EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${provider.providerName} ${provider.providerLastName}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(provider.providerMail, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 5),
                  Text('Estado: ${provider.providerState}', style: const TextStyle(fontSize: 14)),
                ],
              ),

              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      final providerService = Provider.of<ProviderService>(context, listen: false);
                      providerService.selectProvider = provider.copy();
                      Navigator.pushNamed(context, 'edit_provider');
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
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: const Text('¿Deseas eliminar el proveedor seleccionado?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              final providerService = Provider.of<ProviderService>(context, listen: false);
              await providerService.deleteProvider(provider, context);
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}

BoxDecoration _cardDecoration() => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(25),
  boxShadow: const [
    BoxShadow(color: Colors.black26, offset: Offset(0, 5), blurRadius: 10),
  ],
);
