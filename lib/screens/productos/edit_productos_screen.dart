import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/providers.dart';
import '../../services/services.dart';
import '../../widgets/widgets.dart';
import 'dart:math';

class EditProductosScreen extends StatelessWidget {
  const EditProductosScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final productService = Provider.of<ProductosService>(context);
    return ChangeNotifierProvider(
      create: (_) => ProductoFormProvider(productService.SelectProduct!),
      child: _ProductosScreenBody(productService: productService),
    );
  }
}

class _ProductosScreenBody extends StatelessWidget {
  final ProductosService productService;
  const _ProductosScreenBody({
    //super.key,
    required this.productService
  });
  @override
  Widget build(BuildContext context) {
    final productForm = Provider.of<ProductoFormProvider>(context);
    final random = Random();
    final int colorRandom1 = random.nextInt(255 - 150 + 1) + 150;
    final int colorRandom2 = random.nextInt(255 - 150 + 1) + 150;
    final int colorRandom3 = random.nextInt(255 - 150 + 1) + 150;
    return Scaffold(
      backgroundColor: Color.fromARGB(255, colorRandom1, colorRandom2, colorRandom3),
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Modificar Producto Seleccionado',
          style: TextStyle(fontSize: MediaQuery.of(context).size.width * 0.05)
        ),
        backgroundColor: Color.fromARGB(255, colorRandom1, colorRandom2, colorRandom3),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: <Widget>[
                EditImageProduct(url: productService.SelectProduct!.productoImage),
                deletProductButton(productForm, productService, context)
              ],
            ),
            const SizedBox(height: 30),
            const FormProduct(),
            const SizedBox(height: 80),
            saveProductButton(productForm, productService, context)
          ],
        ),
      ),
    );
  }
}
