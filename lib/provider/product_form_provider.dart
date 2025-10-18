import 'package:flutter/material.dart';
import 'package:solemne3/models/products.dart';

class ProductFormProvider extends ChangeNotifier {
  GlobalKey<FormState> formkey = new GlobalKey<FormState>();
  Listado product;
  ProductFormProvider(this.product);

  bool isValidForm() {
    return formkey.currentState?.validate() ?? false;
  }
}
