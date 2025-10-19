import 'package:examen_ariel_arredondo/models/models.dart';
import '../../providers/providers.dart';
import '../../services/services.dart';
import 'package:flutter/material.dart';

class homeButton extends StatelessWidget {
  final String textButton;
  final String pathButton;
  const homeButton({super.key, required this.pathButton, required this.textButton});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: SizedBox(
        width: double.infinity,
        child: MaterialButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          disabledColor: Colors.blueGrey,
          color: Colors.deepPurpleAccent,
          elevation: 20,
          onPressed: () => Navigator.pushNamed(context, pathButton),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 80, vertical: 10),
            child: Text(
              textButton,
              style: TextStyle(
                fontSize: 25,
                color: Colors.white)
              ),
          ),
        ),
      ),
    );
  }
}

Widget createProductButton (ProductosService productService, BuildContext context, String pagina) {
  return Padding(
    padding: const EdgeInsets.only(right: 10),
    child: SizedBox(
      width: 40,
      height: 40,
      child: FloatingActionButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100)
        ),
        backgroundColor: Colors.blueGrey,
        child: Icon(
          Icons.add_box,
          color: Colors.white,
        ),
        onPressed: () {
          productService.SelectProduct = ListadoProductos(
            productoId: 0,
            productoName: '',
            productoPrice: 0,
            productoImage: 'https://img.freepik.com/vector-premium/vector-icono-imagen-predeterminado-pagina-imagen-faltante-diseno-sitio-web-o-aplicacion-movil-no-hay-foto-disponible_87543-11093.jpg',
            productoState: '',
          );
          Navigator.pushNamed(context, pagina);
        },
      ),
    ),
  );
}

Widget createCategoryButton (CategoriasService categoryService, BuildContext context, String pagina) {
  return Padding(
    padding: const EdgeInsets.only(right: 10),
    child: SizedBox(
      width: 40,
      height: 40,
      child: FloatingActionButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100)
        ),
        backgroundColor: Colors.blueGrey,
        child: Icon(
          Icons.add_box,
          color: Colors.white,
        ),
        onPressed: () {
          categoryService.SelectCategory = ListadoCategorias(
            categoriaId: 0,
            categoriaName: '',
            categoriaState: '',
          );
          Navigator.pushNamed(context, pagina);
        },
      ),
    ),
  );
}

Widget createProviderButton (ProveedoresService providerService, BuildContext context, String pagina) {
  return Padding(
    padding: const EdgeInsets.only(right: 10),
    child: SizedBox(
      width: 40,
      height: 40,
      child: FloatingActionButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100)
        ),
        backgroundColor: Colors.blueGrey,
        child: Icon(
          Icons.add_box,
          color: Colors.white,
        ),
        onPressed: () {
          providerService.SelectProvider = ListadoProveedores(
            proveedorId: 0,
            proveedorName: '',
            proveedorLastName: '',
            proveedorMail: '',
            proveedorState: '',
          );
          Navigator.pushNamed(context, pagina);
        },
      ),
    ),
  );
}

Widget saveProductButton (ProductoFormProvider productForm, ProductosService productService, BuildContext context) {
  return SizedBox(
    width: 200,
    height: 60,
    child: FloatingActionButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10)
      ),
      backgroundColor: Colors.blueAccent,
      onPressed: () async {
        if (!productForm.isValidForm()) return;
        await productService.editOrCreateProductos(productForm.producto, context);
      },
      heroTag: null,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.save_as_rounded,
            color: Colors.white,
          ),
          SizedBox(width: 15),
          Text('Guardar Cambios'),
        ],
      ),
    ),
  );
}

Widget saveCategoryButton (CategoriaFormProvider categoryForm, CategoriasService categoryService, BuildContext context) {
  return SizedBox(
    width: 200,
    height: 60,
    child: FloatingActionButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10)
      ),
      backgroundColor: Colors.blueAccent,
      onPressed: () async {
        if (!categoryForm.isValidForm()) return;
        await categoryService.editOrCreateCategorias(categoryForm.categoria, context);
      },
      heroTag: null,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.save_as_rounded,
            color: Colors.white,
          ),
          SizedBox(width: 15),
          Text('Guardar Cambios'),
        ],
      ),
    ),
  );
}

Widget saveProviderButton (ProveedorFormProvider providerForm, ProveedoresService providerService, BuildContext context) {
  return SizedBox(
    width: 200,
    height: 60,
    child: FloatingActionButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10)
      ),
      backgroundColor: Colors.blueAccent,
      onPressed: () async {
        if (!providerForm.isValidForm()) return;
        await providerService.editOrCreateProveedores(providerForm.proveedor, context);
      },
      heroTag: null,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.save_as_rounded,
            color: Colors.white,
          ),
          SizedBox(width: 15),
          Text('Guardar Cambios'),
        ],
      ),
    ),
  );
}

Widget deletProductButton (ProductoFormProvider productForm, ProductosService productService, BuildContext context) {
  return Positioned(
    right: 10,
    child: FloatingActionButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(100)
      ),
      backgroundColor: Colors.red,
      onPressed: () async {
        if (!productForm.isValidForm()) return;
        await productService.deleteProducto(productForm.producto, context);
      },
      heroTag: null,
      child: const Icon(
        Icons.delete,
        color: Colors.white
      ),
    ),
  );
}

Widget deletCategoryButton (CategoriaFormProvider categoryForm, CategoriasService categoryService, BuildContext context) {
  return SizedBox(
    width: 100,
    height: 60,
    child: FloatingActionButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(100)
      ),
      backgroundColor: Colors.red,
      onPressed: () async {
        if (!categoryForm.isValidForm()) return;
        await categoryService.deleteCategoria(categoryForm.categoria, context);
      },
      heroTag: null,
      child: const Icon(
        Icons.delete,
        color: Colors.white
      ),
    ),
  );
}

Widget deletProviderButton (ProveedorFormProvider providerForm, ProveedoresService providerService, BuildContext context) {
  return SizedBox(
    width: 100,
    height: 60,
    child: FloatingActionButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(100)
      ),
      backgroundColor: Colors.red,
      onPressed: () async {
        if (!providerForm.isValidForm()) return;
        await providerService.deleteProveedor(providerForm.proveedor, context);
      },
      heroTag: null,
      child: const Icon(
        Icons.delete,
        color: Colors.white
      ),
    ),
  );
}