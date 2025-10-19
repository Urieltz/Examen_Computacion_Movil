import 'package:flutter/material.dart';
import '../models/models.dart';

class CategoriaFormProvider extends ChangeNotifier {
  GlobalKey<FormState> formkey = new GlobalKey<FormState>();

  ListadoCategorias categoria;
  CategoriaFormProvider(this.categoria);

  bool isValidForm() {
    return formkey.currentState?.validate() ?? false;
  }
}
