import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/providers.dart';
import '../../services/services.dart';
import '../../widgets/widgets.dart';

class CreateCategoriasScreen extends StatelessWidget {
  const CreateCategoriasScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final categoryService = Provider.of<CategoriasService>(context);
    return ChangeNotifierProvider(
      create: (_) => CategoriaFormProvider(categoryService.SelectCategory!),
      child: _CategoriasScreenBody(categoryService: categoryService),
    );
  }
}

class _CategoriasScreenBody extends StatelessWidget {
  final CategoriasService categoryService;
  const _CategoriasScreenBody({
    //super.key,
    required this.categoryService
  });
  @override
  Widget build(BuildContext context) {
    final categoryForm = Provider.of<CategoriaFormProvider>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Crear Categorias',
          style: TextStyle(fontSize: MediaQuery.of(context).size.width * 0.06),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 50),
            const FormCategory(),
            const SizedBox(height: 80),
            saveCategoryButton(categoryForm, categoryService, context)
          ],
        ),
      ),
    );
  }
}
