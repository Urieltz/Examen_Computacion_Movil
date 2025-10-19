import 'dart:convert';

class Categorias {
  Categorias({required this.listadoCategorias});

  List<ListadoCategorias> listadoCategorias;

  factory Categorias.fromJson(String str) => Categorias.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Categorias.fromMap(Map<String, dynamic> json) => Categorias(
    listadoCategorias: List<ListadoCategorias>.from(json["Listado Categorias"].map((x) => ListadoCategorias.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "Listado Categorias": List<dynamic>.from(listadoCategorias.map((x) => x.toMap())),
  };
}

class ListadoCategorias {
  ListadoCategorias({
    required this.categoriaId,
    required this.categoriaName,
    required this.categoriaState,
  });

  int categoriaId;
  String categoriaName;
  String categoriaState;

  factory ListadoCategorias.fromJson(String str) => ListadoCategorias.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ListadoCategorias.fromMap(Map<String, dynamic> json) => ListadoCategorias(
    categoriaId: json["category_id"],
    categoriaName: json["category_name"],
    categoriaState: json["category_state"],
  );

  Map<String, dynamic> toMap() => {
    "category_id": categoriaId,
    "category_name": categoriaName,
    "category_state": categoriaState,
  };

  ListadoCategorias copy() => ListadoCategorias(
    categoriaId: categoriaId,
    categoriaName: categoriaName,
    categoriaState: categoriaState,
  );
}
