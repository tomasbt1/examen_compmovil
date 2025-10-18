import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:solemne3/models/products.dart';

class ProductService extends ChangeNotifier {
  final String _user = 'test';
  final String _pass = 'test2023';
  final String _baseUrl = '143.198.118.203:8100';

  List<Listado> products = [];
  Listado? selectProduct;
  bool isEditCreate = true;
  bool isLoading = true;

  ProductService() {
    loadProducts();
  }

  Future loadProducts() async {
    isLoading = true;
    notifyListeners();
    final url = Uri.http(_baseUrl, 'ejemplos/product_list_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    final response = await http.get(url, headers: {'authorization': basicAuth});
    final productMap = Product.fromJson(response.body);
    products = productMap.listado;
    isLoading = false;
    notifyListeners();
  }

  Future editOrCreateProduct(Listado product) async {
    isEditCreate = true;
    notifyListeners();
    if (product.productId == 0) {
      await createProduct(product);
    } else {
      await updateProduct(product);
    }
    isEditCreate = false;
    notifyListeners();
  }

  Future createProduct(Listado product) async {
    final url = Uri.http(_baseUrl, 'ejemplos/product_add_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    await http.post(
      url,
      headers: {'authorization': basicAuth,'Content-Type': 'application/json; charset=UTF-8'},
      body: json.encode({
        "product_name": product.productName,
        "product_price": product.productPrice,
        "product_image": product.productImage
      }),
    );
    products.add(product);
  }

  Future updateProduct(Listado product) async {
    final url = Uri.http(_baseUrl, 'ejemplos/product_edit_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    await http.post(
      url,
      headers: {'authorization': basicAuth,'Content-Type': 'application/json; charset=UTF-8'},
      body: json.encode({
        "product_id": product.productId,
        "product_name": product.productName,
        "product_price": product.productPrice,
        "product_image": product.productImage,
        "product_state": product.productState
      }),
    );
    final index = products.indexWhere((e) => e.productId == product.productId);
    if (index != -1) products[index] = product;
  }

  Future deleteProduct(Listado product, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/product_del_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    await http.post(
      url,
      headers: {'authorization': basicAuth,'Content-Type': 'application/json; charset=UTF-8'},
      body: json.encode({"product_id": product.productId}),
    );
    products.clear();
    await loadProducts();
    Navigator.of(context).pushNamed('list_product');
  }
}
