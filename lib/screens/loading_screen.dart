import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Image(image: NetworkImage('https://media.tenor.com/9KOdDxBLdIcAAAAM/rat-wheel.gif'))),
    );
  }
}
