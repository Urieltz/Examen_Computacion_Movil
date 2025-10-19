import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/providers.dart';

class FormProvider extends StatelessWidget {
  const FormProvider({super.key});

  @override
  Widget build(BuildContext context) {
    final providerForm = Provider.of<ProveedorFormProvider>(context);
    final provider = providerForm.proveedor;
    return Container(
      padding: const EdgeInsets.only(right: 5, left: 5, top: 10),
      width: double.infinity,
      child: Form(
        key: providerForm.formkey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          spacing: 30,
          children: [
            TextFormField(
              initialValue: provider.proveedorName,
              onChanged: (value) => provider.proveedorName = value,
              validator: (value) {
                if (value == null || value.length < 1) {
                  return 'El nombre es obligatorio';
                }
              },
              decoration: InputDecoration(
                icon: Icon(Icons.person_add),
                hintText: 'Nombre del Proveedor',
                labelText: 'Nombre',
              ),
            ),
            TextFormField(
              initialValue: provider.proveedorLastName,
              onChanged: (value) => provider.proveedorLastName = value,
              validator: (value) {
                if (value == null || value.length < 1) {
                  return 'El Apellido es obligatorio';
                }
              },
              decoration: InputDecoration(
                icon: Icon(Icons.person_add),
                hintText: 'Apellido del Proveedor',
                labelText: 'Apellido',
              ),
            ),
            TextFormField(
              initialValue: provider.proveedorMail,
              onChanged: (value) => provider.proveedorMail = value,
              validator: (value) {
                if (value == null || value.length < 1) {
                  return 'El Correo es obligatorio';
                }
              },
              decoration: InputDecoration(
                icon: Icon(Icons.email),
                hintText: 'Correo del Proveedor',
                labelText: 'Correo',
              ),
            ),
            TextFormField(
              initialValue: provider.proveedorState,
              onChanged: (value) => provider.proveedorState = value,
              validator: (value) {
                if (value == null || value.length < 1) {
                  return 'El Estado es obligatorio';
                }
              },
              decoration: InputDecoration(
                icon: Icon(Icons.question_mark_rounded),
                hintText: 'Estado del Proveedor',
                labelText: 'Estado',
              ),
            ),
          ],
        ),
      ),
    );
  }
}