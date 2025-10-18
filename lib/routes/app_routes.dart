import 'package:flutter/material.dart';
import 'package:solemne3/screens/categories/view_category_screen.dart';
import 'package:solemne3/screens/products/view_product_screen.dart';
import 'package:solemne3/screens/providers/view_provider_screen.dart';
import 'package:solemne3/screens/screen.dart';

class AppRoutes {
  static const initialRoute = 'login';

  static Map<String, Widget Function(BuildContext)> routes = {

    'login': (BuildContext context) => const LoginScreen(),
    'register': (BuildContext context) => const RegisterScreen(),
    'home': (BuildContext context) => const HomeScreen(),


    'list_product': (BuildContext context) => const ListProductScreen(),
    'create_product': (BuildContext context) => const CreateProductScreen(),
    'edit_product': (BuildContext context) => const EditProductScreen(),
    'view_product': (BuildContext context) => const ViewProductScreen(),

    'list_category': (BuildContext context) => const ListCategoryScreen(),
    'create_category': (BuildContext context) => const CreateCategoryScreen(),
    'edit_category': (BuildContext context) => const EditCategoryScreen(),
    'view_category': (BuildContext context) => const ViewCategoryScreen(),


    'list_provider': (BuildContext context) => const ListProviderScreen(),
    'create_provider': (BuildContext context) => const CreateProviderScreen(),
    'edit_provider': (BuildContext context) => const EditProviderScreen(),
    'view_provider': (BuildContext context) => const ViewProviderScreen(), 

    'error': (BuildContext context) => const ErrorScreen(),
  };

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return MaterialPageRoute(builder: (context) => const ErrorScreen());
  }
}
