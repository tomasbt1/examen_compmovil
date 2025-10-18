import 'dart:convert';

class ProviderModel {
  ProviderModel({required this.listado});
  List<ListadoProvider> listado;

  factory ProviderModel.fromJson(String str) => ProviderModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ProviderModel.fromMap(Map<String, dynamic> json) => ProviderModel(
        listado: List<ListadoProvider>.from(
            json["Proveedores Listado"].map((x) => ListadoProvider.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "Proveedores Listado": List<dynamic>.from(listado.map((x) => x.toMap())),
      };
}

class ListadoProvider {
  ListadoProvider({
    required this.providerId,
    required this.providerName,
    required this.providerLastName,
    required this.providerMail,
    required this.providerState,
  });

  int providerId;
  String providerName;
  String providerLastName;
  String providerMail;
  String providerState;

  factory ListadoProvider.fromJson(String str) =>
      ListadoProvider.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ListadoProvider.fromMap(Map<String, dynamic> json) => ListadoProvider(
        providerId: json['providerid'], 
        providerName: json['provider_name'],
        providerLastName: json['provider_last_name'],
        providerMail: json['provider_mail'],
        providerState: json['provider_state'],
      );

  Map<String, dynamic> toMap() => {
        "providerid": providerId,
        "provider_name": providerName,
        "provider_last_name": providerLastName,
        "provider_mail": providerMail,
        "provider_state": providerState,
      };

  ListadoProvider copy() => ListadoProvider(
        providerId: providerId,
        providerName: providerName,
        providerLastName: providerLastName,
        providerMail: providerMail,
        providerState: providerState,
      );
}
