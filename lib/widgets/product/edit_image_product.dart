import 'package:flutter/material.dart';

class EditImageProduct extends StatelessWidget {
  final String? url;
  const EditImageProduct({super.key, this.url});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 20, right: 20),
      alignment: Alignment.center,
      child: SizedBox(
        width: double.infinity,
        height: 200,
        child: url == null
        ? const Image(
          image: NetworkImage('https://img.freepik.com/vector-premium/vector-icono-imagen-predeterminado-pagina-imagen-faltante-diseno-sitio-web-o-aplicacion-movil-no-hay-foto-disponible_87543-11093.jpg'),
          fit: BoxFit.contain,
        )
        : FadeInImage(
          placeholder: NetworkImage('https://upload.wikimedia.org/wikipedia/commons/b/b1/Loading_icon.gif'),
          image: NetworkImage(url!),
          fit: BoxFit.contain,
        )
      ),
    );
  }
}
