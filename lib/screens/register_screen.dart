import 'package:flutter/material.dart';
import '../widgets/widgets.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CardLogin(
        child: LoginAreaForm(
          textTile: 'Registro de Usuario',
          textButton: 'Registrar',
          pathButton: 'login',
          loginRegister: 2,
          textFinalButton: 'Accede si ya tienes una cuenta',
          path: 'login',
        ),
      ),
    );
  }
}
