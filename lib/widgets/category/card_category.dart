import 'package:examen_ariel_arredondo/models/models.dart';
import 'package:flutter/material.dart';
import '../widgets.dart';

class CardCategory extends StatelessWidget {
  final ListadoCategorias category;
  const CardCategory({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        margin: const EdgeInsets.only(top: 30, bottom: 10),
        width: double.infinity,
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            DetailCategory(
              categoryName: category.categoriaName,
              categoryId: category.categoriaId,
              categoryState: category.categoriaState,
            ),
          ],
        ),
      ),
    );
  }
}