import 'package:flutter/material.dart';
import '../../models/models.dart';
import '../widgets.dart';

class CardProvider extends StatelessWidget {
  final ListadoProveedores provider;
  const CardProvider({super.key, required this.provider});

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
            DetailProvider(
              providerName: provider.proveedorName,
              providerLastName: provider.proveedorLastName,
              providerMail: provider.proveedorMail,
              providerId: provider.proveedorId,
              providerState: provider.proveedorState,
            ),
          ],
        ),
      ),
    );
  }
}