import 'dart:convert';

class Proveedores {
  Proveedores({required this.listadoProveedores});

  List<ListadoProveedores> listadoProveedores;

  factory Proveedores.fromJson(String str) => Proveedores.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Proveedores.fromMap(Map<String, dynamic> json) => Proveedores(
    listadoProveedores: List<ListadoProveedores>.from(json["Proveedores Listado"].map((x) => ListadoProveedores.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "Proveedores Listado": List<dynamic>.from(listadoProveedores.map((x) => x.toMap())),
  };
}

class ListadoProveedores {
  ListadoProveedores({
    required this.proveedorId,
    required this.proveedorName,
    required this.proveedorLastName,
    required this.proveedorMail,
    required this.proveedorState,
  });

  int proveedorId;
  String proveedorName;
  String proveedorLastName;
  String proveedorMail;
  String proveedorState;

  factory ListadoProveedores.fromJson(String str) => ListadoProveedores.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ListadoProveedores.fromMap(Map<String, dynamic> json) => ListadoProveedores(
    proveedorId: json["providerid"],
    proveedorName: json["provider_name"],
    proveedorLastName: json["provider_last_name"],
    proveedorMail: json["provider_mail"],
    proveedorState: json["provider_state"],
  );

  Map<String, dynamic> toMap() => {
    "providerid": proveedorId,
    "provider_name": proveedorName,
    "provider_last_name": proveedorLastName,
    "provider_mail": proveedorMail,
    "provider_state": proveedorState,
  };

  ListadoProveedores copy() => ListadoProveedores(
    proveedorId: proveedorId,
    proveedorName: proveedorName,
    proveedorLastName: proveedorLastName,
    proveedorMail: proveedorMail,
    proveedorState: proveedorState,
  );
}
