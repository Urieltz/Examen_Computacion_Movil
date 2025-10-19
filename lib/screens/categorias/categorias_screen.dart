import 'package:examen_ariel_arredondo/screens/screens.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/services.dart';
import '../../widgets/widgets.dart';

class CategoriasScreen extends StatelessWidget {
  const CategoriasScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final categoryService = Provider.of<CategoriasService>(context);
    if (categoryService.isLoading) return LoadingScreen();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categorias'),
        actions: [
          createCategoryButton(categoryService, context, 'create_categorias'),
        ],
      ),
      body: ListView.builder(
        itemCount: categoryService.categories.length,
        itemBuilder: (BuildContext context, index) => GestureDetector(
          onTap: () {
            categoryService.SelectCategory = categoryService.categories[index]
                .copy();
            Navigator.pushNamed(context, 'edit_categorias');
          },
          child: CardCategory(category: categoryService.categories[index]),
        ),
      ),
    );
  }
}
