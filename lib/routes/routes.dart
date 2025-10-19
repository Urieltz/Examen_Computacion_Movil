import 'package:flutter/material.dart';
import '../screens/screens.dart';

class AppRoutes {
  static const initialRoute = 'login';
  static Map<String, Widget Function(BuildContext)> routes = {
    'login': (BuildContext context) => const LoginScreen(),
    'register': (BuildContext context) => const RegisterScreen(),
    'home': (BuildContext context) => const HomeScreen(),
    'categorias': (BuildContext context) => const CategoriasScreen(),
    'create_categorias': (BuildContext context) => const CreateCategoriasScreen(),
    'edit_categorias': (BuildContext context) => const EditCategoriasScreen(),
    'productos': (BuildContext context) => const ProductosScreen(),
    'create_productos': (BuildContext context) => const CreateProductosScreen(),
    'edit_productos': (BuildContext context) => const EditProductosScreen(),
    'proveedores': (BuildContext context) => const ProveedoresScreen(),
    'create_proveedores': (BuildContext context) => const CreateProveedoresScreen(),
    'edit_proveedores': (BuildContext context) => const EditProveedoresScreen(),
    'error': (BuildContext context) => const ErrorScreen(),
  };

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return MaterialPageRoute(builder: (context) => const ErrorScreen());
  }
}
