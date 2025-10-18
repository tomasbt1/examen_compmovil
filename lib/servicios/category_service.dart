import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:solemne3/models/category.dart';

class CategoryService extends ChangeNotifier {
  final String _user = 'test';
  final String _pass = 'test2023';
  final String _baseUrl = '143.198.118.203:8100';

  List<ListadoCategory> categories = [];
  ListadoCategory? selectCategory;
  bool isEditCreate = true;
  bool isLoading = true;

  CategoryService() {
    loadCategories();
  }

  Future loadCategories() async {
    try {
      isLoading = true;
      notifyListeners();

      final url = Uri.http(_baseUrl, 'ejemplos/category_list_rest/');
      String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
      final response = await http.get(url, headers: {'authorization': basicAuth});

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        categories = Category.fromMap(decoded).listado;
      } else {
        categories = [];
        print('Error loading categories: ${response.statusCode}');
      }
    } catch (e) {
      categories = [];
      print('Exception loading categories: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future editOrCreateCategory(ListadoCategory category) async {
    isEditCreate = true;
    notifyListeners();
    if (category.categoryId == 0) {
      await createCategory(category);
    } else {
      await updateCategory(category);
    }
    isEditCreate = false;
    notifyListeners();
  }

  Future createCategory(ListadoCategory category) async {
    final url = Uri.http(_baseUrl, 'ejemplos/category_add_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    await http.post(
      url,
      headers: {'authorization': basicAuth, 'Content-Type': 'application/json; charset=UTF-8'},
      body: json.encode({"category_name": category.categoryName}),
    );
    categories.add(category);
    notifyListeners();
  }

  Future updateCategory(ListadoCategory category) async {
    final url = Uri.http(_baseUrl, 'ejemplos/category_edit_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    await http.post(
      url,
      headers: {'authorization': basicAuth, 'Content-Type': 'application/json; charset=UTF-8'},
      body: json.encode({
        "category_id": category.categoryId,
        "category_name": category.categoryName,
        "category_state": category.categoryState
      }),
    );
    final index = categories.indexWhere((e) => e.categoryId == category.categoryId);
    if (index != -1) categories[index] = category;
    notifyListeners();
  }

  Future deleteCategory(ListadoCategory category, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/category_del_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    await http.post(
      url,
      headers: {'authorization': basicAuth, 'Content-Type': 'application/json; charset=UTF-8'},
      body: json.encode({"category_id": category.categoryId}),
    );
    categories.clear();
    await loadCategories();
    Navigator.of(context).pushNamed('list_category');
  }
}
