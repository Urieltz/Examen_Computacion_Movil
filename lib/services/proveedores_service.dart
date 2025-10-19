import 'package:examen_ariel_arredondo/models/models.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ProveedoresService extends ChangeNotifier {
  final String _baseUrl = '143.198.118.203:8100';
  final String _user = 'test';
  final String _pass = 'test2023';

  List<ListadoProveedores> providers = [];
  ListadoProveedores? SelectProvider;
  bool isEditCreate = true;
  bool isLoading = true;

  ProveedoresService() {
    loadProveedores();
  }

  Future loadProveedores() async {
    isLoading = true;
    notifyListeners();
    final url = Uri.http(_baseUrl, 'ejemplos/provider_list_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.get(url, headers: {'authorization': basicAuth});
    //print(response.body);
    final proveedorMap = Proveedores.fromJson(response.body);
    providers = proveedorMap.listadoProveedores;
    isLoading = false;
    notifyListeners();
  }

  Future editOrCreateProveedores(ListadoProveedores proveedor, BuildContext context) async {
    isEditCreate = true;
    notifyListeners();
    if (proveedor.proveedorId == 0) {
      await this.createProveedor(proveedor, context);
    } else {
      await this.updateProveedor(proveedor, context);
    }
    isEditCreate = false;
    notifyListeners();
  }

  Future updateProveedor(ListadoProveedores proveedor, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/provider_edit_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.post(
      url,
      body: proveedor.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    //print(decodeResp);
    //actualizamos el listado
    final index = providers.indexWhere(
      (element) => element.proveedorId == proveedor.proveedorId,
    );
    providers[index] = proveedor;
    loadProveedores();
    Navigator.of(context).pushNamed('proveedores');
    return "Proveedor Modificado";
  }

  Future createProveedor(ListadoProveedores proveedor, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/provider_add_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.post(
      url,
      body: proveedor.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    //print(decodeResp);
    //agregar al listado
    this.providers.add(proveedor);
    loadProveedores();
    Navigator.of(context).pushNamed('proveedores');
    return "Proveedor Creado";
  }

  Future deleteProveedor(ListadoProveedores proveedor, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/provider_del_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.post(
      url,
      body: proveedor.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    //print(decodeResp);
    //elimina del listado
    this.providers.clear();
    loadProveedores();
    Navigator.of(context).pushNamed('proveedores');
    return "Proveedor Eliminado";
  }
}
