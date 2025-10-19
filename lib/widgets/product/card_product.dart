import 'package:flutter/material.dart';
import '../../models/models.dart';
import '../widgets.dart';

class CardProduct extends StatelessWidget {
  final ListadoProductos product;
  const CardProduct({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Container(
        margin: const EdgeInsets.only(top: 10, bottom: 10),
        decoration: _cardDecorations(),
        child: Stack(
          children: [
            DetailProduct(productName: product.productoName),
            ImageProduct(url: product.productoImage),
            PriceProduct(productPrice: product.productoPrice),
          ],
        ),
      ),
    );
  }
}

BoxDecoration _cardDecorations() => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(10),
  boxShadow: const [
    BoxShadow(color: Colors.black, offset: Offset(0, 5), blurRadius: 10),
  ],
);
