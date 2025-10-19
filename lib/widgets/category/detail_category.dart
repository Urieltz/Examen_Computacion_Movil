import 'package:flutter/material.dart';

class DetailCategory extends StatelessWidget {
  final String categoryName;
  final int categoryId;
  final String categoryState;
  const DetailCategory({
    super.key,
    required this.categoryName,
    required this.categoryId,
    required this.categoryState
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
                  "ID: $categoryId",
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
                  "Nombre: $categoryName",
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
                        text: categoryState,
                        style: TextStyle(
                          fontSize: 20,
                          color: categoryState == 'Activa' ? Colors.blueAccent : Colors.red,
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