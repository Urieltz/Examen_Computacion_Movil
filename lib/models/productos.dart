import 'dart:convert';

class Productos {
  Productos({required this.listadoProductos});

  List<ListadoProductos> listadoProductos;

  factory Productos.fromJson(String str) => Productos.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Productos.fromMap(Map<String, dynamic> json) => Productos(
    listadoProductos: List<ListadoProductos>.from(json["Listado"].map((x) => ListadoProductos.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "Listado": List<dynamic>.from(listadoProductos.map((x) => x.toMap())),
  };
}

class ListadoProductos {
  ListadoProductos({
    required this.productoId,
    required this.productoName,
    required this.productoPrice,
    required this.productoImage,
    required this.productoState,
  });

  int productoId;
  String productoName;
  int productoPrice;
  String productoImage;
  String productoState;

  factory ListadoProductos.fromJson(String str) => ListadoProductos.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ListadoProductos.fromMap(Map<String, dynamic> json) => ListadoProductos(
    productoId: json["product_id"],
    productoName: json["product_name"],
    productoPrice: json["product_price"],
    productoImage: json["product_image"],
    productoState: json["product_state"],
  );

  Map<String, dynamic> toMap() => {
    "product_id": productoId,
    "product_name": productoName,
    "product_price": productoPrice,
    "product_image": productoImage,
    "product_state": productoState,
  };

  ListadoProductos copy() => ListadoProductos(
    productoId: productoId,
    productoName: productoName,
    productoPrice: productoPrice,
    productoImage: productoImage,
    productoState: productoState,
  );
}
