import 'package:flutter/material.dart';

class CardLogin extends StatelessWidget {
  final Widget child;
  const CardLogin({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.deepPurpleAccent,
            Colors.green
            ]
        )
      ),
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          SafeArea(
            child: Container(
              width: double.infinity,
              margin: EdgeInsets.only(top: 100),
              child: Icon(
                Icons.person_pin,
                color: Colors.white,
                size: 100,
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
