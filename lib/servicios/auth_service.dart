import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AuthServices extends ChangeNotifier {
  final String _baseUrl = '143.198.118.203:8100';
  final String _user = 'test';
  final String _pass = 'test2023';

  bool isAuthenticated = false;

  Future<String?> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      return 'Usuario o contraseña vacíos';
    }

    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';


    final url = Uri.http(_baseUrl, 'ejemplos/product_list_rest/');
    final response = await http.get(url, headers: {'authorization': basicAuth});

    if (response.statusCode == 200) {
      isAuthenticated = true;
      notifyListeners();
      return null; 
    } else {
      return 'Usuario o contraseña inválidos';
    }
  }

  Future<String?> createUser(String username, String password) async {

    return null;
  }
}
