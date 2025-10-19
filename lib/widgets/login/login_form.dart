import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/providers.dart';
import '../../services/services.dart';

class LoginForm extends StatelessWidget {
  final String textButton;
  final String pathButton;
  final int loginRegister;

  const LoginForm({
    super.key,
    required this.textButton,
    required this.pathButton,
    required this.loginRegister,
  });

  @override
  Widget build(BuildContext context) {
    final LoginForm = Provider.of<LoginFormProvider>(context);

    return Form(
      key: LoginForm.formkey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          TextFormField(
            style: TextStyle(color: Colors.white),
            autocorrect: false,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              hintText: 'Ingrese su correo',
              hintStyle: TextStyle(color: Colors.grey),
              labelText: 'Email',
              labelStyle: TextStyle(color: Colors.white),
              prefixIcon: Icon(
                Icons.people,
                color: Colors.white,
              ),
            ),
            onChanged: (value) => LoginForm.email = value,
            validator: (value) {
              return (value != null && value.length > 4)
                  ? null
                  : 'El usuario no puede estar vacio o ser de menos de 4 caracteres';
            },
          ),
          SizedBox(height: 30),
          TextFormField(
            style: TextStyle(color: Colors.white),
            autocorrect: false,
            obscureText: true,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              hintText: '*********',
              hintStyle: TextStyle(color: Colors.grey),
              labelText: 'Password',
              labelStyle: TextStyle(color: Colors.white),
              prefixIcon: Icon(
                Icons.lock_outline,
                color: Colors.white,
              ),
            ),
            onChanged: (value) => LoginForm.pasword = value,
            validator: (value) {
              return (value != null && value.length > 4)
                  ? null
                  : 'la contraseña no puede estar vacio o ser de menos de 4 caracteres';
            },
          ),
          SizedBox(height: 30),
          MaterialButton(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(10),
            ),
            disabledColor: Colors.grey,
            color: Colors.blueGrey,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 80, vertical: 10),
              child: Text(textButton, style: TextStyle(color: Colors.white)),
            ),
            elevation: 0,
            onPressed: LoginForm.isLoading
                ? null
                : () async {
                    FocusScope.of(context).unfocus();
                    final authService = Provider.of<AuthServices>(
                      context,
                      listen: false,
                    );
                    if (!LoginForm.isValidForm()) return;
                    if (loginRegister == 1) {
                      final String? errorMessage = await authService.login(
                        LoginForm.email,
                        LoginForm.pasword,
                      );
                      if (errorMessage == null) {
                        Navigator.pushNamed(context, pathButton);
                      } else {
                        print(errorMessage);
                      }
                    } else {
                      final String? errorMessage = await authService.createUser(
                        LoginForm.email,
                        LoginForm.pasword,
                      );
                      if (errorMessage == null) {
                        Navigator.pushNamed(context, pathButton);
                      } else {
                        print(errorMessage);
                      }
                    }
                    LoginForm.isLoading = false;
                  },
          ),
        ],
      ),
    );
  }
}
