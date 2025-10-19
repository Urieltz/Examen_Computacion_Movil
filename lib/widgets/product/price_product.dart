import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

final monedaChile = NumberFormat.currency(
  symbol: '',
  locale: 'es_CL',
  decimalDigits: 0
);

class PriceProduct extends StatelessWidget {
  final int productPrice;
  const PriceProduct({super.key, required this.productPrice});
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      child: FittedBox(
        fit: BoxFit.contain,
        child: Text(
          monedaChile.format(productPrice),
          style: const TextStyle(
            fontSize: 15,
            color: Colors.black
          ),
        ),
      ),
    );
  }
}