import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:solemne3/models/provider.dart';

class ProviderService extends ChangeNotifier {
  final String _user = 'test';
  final String _pass = 'test2023';
  final String _baseUrl = '143.198.118.203:8100';

  List<ListadoProvider> providers = [];
  ListadoProvider? selectProvider;
  bool isEditCreate = true;
  bool isLoading = true;

  ProviderService() {
    loadProviders();
  }

  Future loadProviders() async {
    isLoading = true;
    notifyListeners();

    final url = Uri.http(_baseUrl, 'ejemplos/provider_list_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    final response = await http.get(url, headers: {'authorization': basicAuth});

    final providerMap = ProviderModel.fromJson(response.body);
    providers = providerMap.listado;

    isLoading = false;
    notifyListeners();
  }

  Future editOrCreateProvider(ListadoProvider provider) async {
    isEditCreate = true;
    notifyListeners();
    if (provider.providerId == 0) {
      await createProvider(provider);
    } else {
      await updateProvider(provider);
    }
    isEditCreate = false;
    notifyListeners();
  }

  Future createProvider(ListadoProvider provider) async {
    final url = Uri.http(_baseUrl, 'ejemplos/provider_add_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    await http.post(
      url,
      headers: {'authorization': basicAuth,'Content-Type': 'application/json; charset=UTF-8'},
      body: json.encode({
        "provider_name": provider.providerName,
        "provider_last_name": provider.providerLastName,
        "provider_mail": provider.providerMail,
        "provider_state": provider.providerState
      }),
    );
    providers.add(provider);
  }

  Future updateProvider(ListadoProvider provider) async {
    final url = Uri.http(_baseUrl, 'ejemplos/provider_edit_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    await http.post(
      url,
      headers: {'authorization': basicAuth,'Content-Type': 'application/json; charset=UTF-8'},
      body: json.encode({
        "provider_id": provider.providerId,
        "provider_name": provider.providerName,
        "provider_last_name": provider.providerLastName,
        "provider_mail": provider.providerMail,
        "provider_state": provider.providerState
      }),
    );
    final index = providers.indexWhere((e) => e.providerId == provider.providerId);
    if (index != -1) providers[index] = provider;
  }

  Future deleteProvider(ListadoProvider provider, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/provider_del_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    await http.post(
      url,
      headers: {'authorization': basicAuth,'Content-Type': 'application/json; charset=UTF-8'},
      body: json.encode({"provider_id": provider.providerId}),
    );
    providers.clear();
    await loadProviders();
    Navigator.of(context).pushNamed('list_provider');
  }
}
