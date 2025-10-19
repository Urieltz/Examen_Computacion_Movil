import 'package:flutter/material.dart';
import '../widgets/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
          icon: Icon(Icons.logout),
          onPressed: () {
            Navigator.of(context).pushNamed('login');
          },
        ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white,
              Colors.green
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter
          ),
        ),
        width: double.infinity,
        height: double.infinity,
        child: Column(
          children: [
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Presione donde quiera ir',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 50),
            SizedBox(
              height: 100,
              child: homeButton(
                textButton: 'Categorías',
                pathButton: 'categorias'
              )
            ),
            SizedBox(height: 50),
            SizedBox(
              height: 100,
              child: homeButton(
                textButton: 'Proveedor',
                pathButton: 'proveedores'
              )
            ),
            SizedBox(height: 50),
            SizedBox(
              height: 100,
              child: homeButton(
                textButton: 'Productos',
                pathButton: 'productos'
              )
            ),
          ],
        ),
      ),
    );
  }
}
