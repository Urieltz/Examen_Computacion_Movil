import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/providers.dart';
import '../../services/services.dart';
import '../../widgets/widgets.dart';

class EditProveedoresScreen extends StatelessWidget {
  const EditProveedoresScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final providerService = Provider.of<ProveedoresService>(context);
    return ChangeNotifierProvider(
      create: (_) => ProveedorFormProvider(providerService.SelectProvider!),
      child: _ProveedoresScreenBody(providerService: providerService),
    );
  }
}

class _ProveedoresScreenBody extends StatelessWidget {
  final ProveedoresService providerService;
  const _ProveedoresScreenBody({
    //super.key,
    required this.providerService
  });
  @override
  Widget build(BuildContext context) {
    final providerForm = Provider.of<ProveedorFormProvider>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Modificar Proveedor Seleccionado',
          style: TextStyle(fontSize: MediaQuery.of(context).size.width * 0.045)
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            const FormProvider(),
            const SizedBox(height: 80),
            saveProviderButton(providerForm, providerService, context),
            const SizedBox(height: 50),
            deletProviderButton(providerForm, providerService, context),
          ],
        ),
      ),
    );
  }
}
