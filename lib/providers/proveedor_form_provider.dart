import 'package:flutter/material.dart';
import '../models/models.dart';

class ProveedorFormProvider extends ChangeNotifier {
  GlobalKey<FormState> formkey = new GlobalKey<FormState>();

  ListadoProveedores proveedor;
  ProveedorFormProvider(this.proveedor);

  bool isValidForm() {
    return formkey.currentState?.validate() ?? false;
  }
}
