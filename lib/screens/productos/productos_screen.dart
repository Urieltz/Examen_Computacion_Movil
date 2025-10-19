import 'package:examen_ariel_arredondo/screens/screens.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/services.dart';
import '../../widgets/widgets.dart';

class ProductosScreen extends StatelessWidget {
  const ProductosScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final productService = Provider.of<ProductosService>(context);
    if (productService.isLoading) return LoadingScreen();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.keyboard_backspace_outlined),
          onPressed: () {
            Navigator.of(context).pushNamed('home');
          },
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          'Listado de Productos',
          style: TextStyle(fontSize: MediaQuery.of(context).size.width * 0.06)
        ),
        actions: [
          createProductButton(productService, context, 'create_productos'),
        ],
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        padding: EdgeInsets.symmetric(horizontal: 5),
        itemCount: productService.products.length,
        itemBuilder: (BuildContext context, index) => GestureDetector(
          onTap: () {
            productService.SelectProduct = productService.products[index]
                .copy();
            Navigator.pushNamed(context, 'edit_productos');
          },
          child: CardProduct(product: productService.products[index]),
        ),
      ),
    );
  }
}
