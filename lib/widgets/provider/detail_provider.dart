import 'package:flutter/material.dart';

class DetailProvider extends StatelessWidget {
  final String providerName;
  final String providerLastName;
  final String providerMail;
  final int providerId;
  final String providerState;
  const DetailProvider({
    super.key,
    required this.providerName,
    required this.providerLastName,
    required this.providerMail,
    required this.providerId,
    required this.providerState
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.red,
          width: 1.0
        )
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "ID: $providerId",
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  "Nombre: $providerName",
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  "Apellido: $providerLastName",
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  "Correo: $providerMail",
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: RichText(
                  text: TextSpan(
                    children: <TextSpan> [
                      TextSpan(
                        text: "Estado: ",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                      TextSpan(
                        text: providerState,
                        style: TextStyle(
                          fontSize: 20,
                          color: providerState == 'Activo' ? Colors.blueAccent : Colors.red,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ]
                  )
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}