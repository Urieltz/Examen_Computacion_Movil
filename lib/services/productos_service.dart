import 'package:examen_ariel_arredondo/models/models.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ProductosService extends ChangeNotifier {
  final String _baseUrl = '143.198.118.203:8100';
  final String _user = 'test';
  final String _pass = 'test2023';

  List<ListadoProductos> products = [];
  ListadoProductos? SelectProduct;
  bool isEditCreate = true;
  bool isLoading = true;

  ProductosService() {
    loadProductos();
  }

  Future loadProductos() async {
    isLoading = true;
    notifyListeners();
    final url = Uri.http(_baseUrl, 'ejemplos/product_list_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.get(url, headers: {'authorization': basicAuth});
    //print(response.body);
    final productoMap = Productos.fromJson(response.body);
    products = productoMap.listadoProductos;
    isLoading = false;
    notifyListeners();
  }

  Future editOrCreateProductos(ListadoProductos producto, BuildContext context) async {
    isEditCreate = true;
    notifyListeners();
    if (producto.productoId == 0) {
      await this.createProducto(producto, context);
    } else {
      await this.updateProducto(producto, context);
    }
    isEditCreate = false;
    notifyListeners();
  }

  Future updateProducto(ListadoProductos producto, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/product_edit_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.post(
      url,
      body: producto.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    //print(decodeResp);
    //actualizamos el listado
    final index = products.indexWhere(
      (element) => element.productoId == producto.productoId,
    );
    products[index] = producto;
    loadProductos();
    Navigator.of(context).pushNamed('productos');
    return "Producto Modificado";
  }

  Future createProducto(ListadoProductos producto, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/product_add_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.post(
      url,
      body: producto.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    //print(decodeResp);
    //agregar al listado
    this.products.add(producto);
    loadProductos();
    Navigator.of(context).pushNamed('productos');
    return "Producto Creado";
  }

  Future deleteProducto(ListadoProductos producto, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/product_del_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.post(
      url,
      body: producto.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    //print(decodeResp);
    //elimina del listado
    this.products.clear();
    loadProductos();
    Navigator.of(context).pushNamed('productos');
    return "Producto Eliminado";
  }
}
