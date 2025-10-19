import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/providers.dart';

class FormProduct extends StatelessWidget {
  const FormProduct({super.key});

  @override
  Widget build(BuildContext context) {
    final productForm = Provider.of<ProductoFormProvider>(context);
    final product = productForm.producto;
    return Container(
      padding: const EdgeInsets.only(right: 5, left: 5, top: 10),
      width: double.infinity,
      child: Form(
        key: productForm.formkey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          spacing: 30,
          children: [
            TextFormField(
              initialValue: product.productoName,
              onChanged: (value) => product.productoName = value,
              validator: (value) {
                if (value == null || value.length < 1) {
                  return 'El nombre es obligatorio';
                }
              },
              decoration: InputDecoration(
                icon: Icon(Icons.account_box),
                hintText: 'Nombre del producto',
                labelText: 'Nombre',
              ),
            ),
            TextFormField(
              initialValue: product.productoPrice.toString(),
              onChanged: (value) {
                if (int.tryParse(value) == null) {
                  product.productoPrice = 0;
                } else {
                  product.productoPrice = int.parse(value);
                }
              },
              decoration: InputDecoration(
                icon: Icon(Icons.price_change),
                hintText: '------',
                labelText: 'Precio',
              ),
            ),
            TextFormField(
              initialValue: product.productoImage,
              onChanged: (value) => product.productoImage = value,
              validator: (value) {
                if (value == null || value.length < 1) {
                  return 'La url es obligatoria';
                }
              },
              decoration: InputDecoration(
                icon: Icon(Icons.image_search),
                hintText: 'Agregue una url',
                labelText: 'URL',
              ),
            ),
          ],
        ),
      ),
    );
  }
}