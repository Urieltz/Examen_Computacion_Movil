import 'package:examen_ariel_arredondo/screens/screens.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/services.dart';
import '../../widgets/widgets.dart';

class ProveedoresScreen extends StatelessWidget {
  const ProveedoresScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final providerService = Provider.of<ProveedoresService>(context);
    if (providerService.isLoading) return LoadingScreen();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Listado de Proveedores',
          style: TextStyle(fontSize: MediaQuery.of(context).size.width * 0.055)
        ),
        actions: [
          createProviderButton(providerService, context, 'create_proveedores'),
        ],
      ),
      body: ListView.builder(
        itemCount: providerService.providers.length,
        itemBuilder: (BuildContext context, index) => GestureDetector(
          onTap: () {
            providerService.SelectProvider = providerService.providers[index]
                .copy();
            Navigator.pushNamed(context, 'edit_proveedores');
          },
          child: CardProvider(provider: providerService.providers[index]),
        ),
      ),
    );
  }
}
