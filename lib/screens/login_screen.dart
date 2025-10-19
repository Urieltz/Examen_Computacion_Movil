import 'package:flutter/material.dart';
import '../widgets/widgets.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CardLogin(
        child: LoginAreaForm(
          textTile: 'Ingreso de Usuario',
          textButton: 'Acceder',
          pathButton: 'home',
          loginRegister: 1,
          textFinalButton: 'Registrate si ya tienes tu cuenta',
          path: 'register',
        ),
      ),
    );
  }
}
