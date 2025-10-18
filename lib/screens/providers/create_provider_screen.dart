import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solemne3/models/provider.dart';
import 'package:solemne3/provider/provider_form_provider.dart';
import 'package:solemne3/servicios/provider_service.dart';
import 'package:solemne3/widgets/providers/form_provider.dart';

class CreateProviderScreen extends StatefulWidget {
  const CreateProviderScreen({super.key});

  @override
  State<CreateProviderScreen> createState() => _CreateProviderScreenState();
}

class _CreateProviderScreenState extends State<CreateProviderScreen> {
  bool _isSaving = false;

  @override
  Widget build(BuildContext context) {
    final providerService = Provider.of<ProviderService>(context, listen: false);
    final provider = providerService.selectProvider ??
        ListadoProvider(
          providerId: 0,
          providerName: '',
          providerLastName: '',
          providerMail: '',
          providerState: 'Activo',
        );

    return ChangeNotifierProvider(
      create: (_) => ProviderFormProvider(provider),
      child: _CreateProviderBody(
        isSaving: _isSaving,
        onSaveChanged: (value) => setState(() => _isSaving = value),
      ),
    );
  }
}

class _CreateProviderBody extends StatelessWidget {
  final bool isSaving;
  final Function(bool) onSaveChanged;

  const _CreateProviderBody({
    required this.isSaving,
    required this.onSaveChanged,
  });

  @override
  Widget build(BuildContext context) {
    final providerForm = Provider.of<ProviderFormProvider>(context);
    final providerService = Provider.of<ProviderService>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Crear Proveedor'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const FormProvider(),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: isSaving
                  ? null
                  : () async {
                      if (!providerForm.isValidForm()) return;

                      onSaveChanged(true);
                      try {
                        await providerService.editOrCreateProvider(providerForm.provider);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Proveedor creado correctamente')),
                        );

                        Navigator.pushReplacementNamed(context, 'list_provider');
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
