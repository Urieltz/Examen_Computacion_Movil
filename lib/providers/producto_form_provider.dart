import 'package:flutter/material.dart';
import '../models/models.dart';

class ProductoFormProvider extends ChangeNotifier {
  GlobalKey<FormState> formkey = new GlobalKey<FormState>();

  ListadoProductos producto;
  ProductoFormProvider(this.producto);

  bool isValidForm() {
    return formkey.currentState?.validate() ?? false;
  }
}
