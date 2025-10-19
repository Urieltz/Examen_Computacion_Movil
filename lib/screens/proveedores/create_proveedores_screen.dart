import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/providers.dart';
import '../../services/services.dart';
import '../../widgets/widgets.dart';

class CreateProveedoresScreen extends StatelessWidget {
  const CreateProveedoresScreen({super.key});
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
          'Crear Proveedores',
          style: TextStyle(fontSize: MediaQuery.of(context).size.width * 0.06),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 50),
            const FormProvider(),
            const SizedBox(height: 80),
            saveProviderButton(providerForm, providerService, context)
          ],
        ),
      ),
    );
  }
}
