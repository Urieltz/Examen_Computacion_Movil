import 'package:examen_ariel_arredondo/models/models.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CategoriasService extends ChangeNotifier {
  final String _baseUrl = '143.198.118.203:8100';
  final String _user = 'test';
  final String _pass = 'test2023';

  List<ListadoCategorias> categories = [];
  ListadoCategorias? SelectCategory;
  bool isEditCreate = true;
  bool isLoading = true;

  CategoriasService() {
    loadCategorias();
  }

  Future loadCategorias() async {
    isLoading = true;
    notifyListeners();
    final url = Uri.http(_baseUrl, 'ejemplos/category_list_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.get(url, headers: {'authorization': basicAuth});
    //print(response.body);
    final categoriaMap = Categorias.fromJson(response.body);
    categories = categoriaMap.listadoCategorias;
    isLoading = false;
    notifyListeners();
  }

  Future editOrCreateCategorias(ListadoCategorias categoria, BuildContext context) async {
    isEditCreate = true;
    notifyListeners();
    if (categoria.categoriaId == 0) {
      await this.createCategoria(categoria, context);
    } else {
      await this.updateCategoria(categoria, context);
    }
    isEditCreate = false;
    notifyListeners();
  }

  Future updateCategoria(ListadoCategorias categoria, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/category_edit_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.post(
      url,
      body: categoria.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    //print(decodeResp);
    //actualizamos el listado
    final index = categories.indexWhere(
      (element) => element.categoriaId == categoria.categoriaId,
    );
    categories[index] = categoria;
    loadCategorias();
    Navigator.of(context).pushNamed('categorias');
    return "Categoria Modificada";
  }

  Future createCategoria(ListadoCategorias categoria, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/category_add_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.post(
      url,
      body: categoria.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    //print(decodeResp);
    //agregar al listado
    this.categories.add(categoria);
    loadCategorias();
    Navigator.of(context).pushNamed('categorias');
    return "Categoria Creada";
  }

  Future deleteCategoria(ListadoCategorias categoria, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/category_del_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.post(
      url,
      body: categoria.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    //print(decodeResp);
    //elimina del listado
    this.categories.clear();
    loadCategorias();
    Navigator.of(context).pushNamed('categorias');
    return "Categoria Eliminada";
  }
}
