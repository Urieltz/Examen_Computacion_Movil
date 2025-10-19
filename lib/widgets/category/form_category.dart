import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/providers.dart';

class FormCategory extends StatelessWidget {
  const FormCategory({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryForm = Provider.of<CategoriaFormProvider>(context);
    final category = categoryForm.categoria;
    return Container(
      padding: const EdgeInsets.only(right: 5, left: 5, top: 10),
      width: double.infinity,
      child: Form(
        key: categoryForm.formkey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          spacing: 30,
          children: [
            TextFormField(
              initialValue: category.categoriaName,
              onChanged: (value) => category.categoriaName = value,
              validator: (value) {
                if (value == null || value.length < 1) {
                  return 'El nombre es obligatorio';
                }
              },
              decoration: InputDecoration(
                icon: Icon(Icons.category),
                hintText: 'Nombre de la Categoria',
                labelText: 'Nombre',
              ),
            ),
            TextFormField(
              initialValue: category.categoriaState,
              onChanged: (value) => category.categoriaState = value,
              validator: (value) {
                if (value == null || value.length < 1) {
                  return 'El Estado es obligatorio';
                }
              },
              decoration: InputDecoration(
                icon: Icon(Icons.question_mark_rounded),
                hintText: 'Estado de la Categoria',
                labelText: 'Estado',
              ),
            ),
          ],
        ),
      ),
    );
  }
}