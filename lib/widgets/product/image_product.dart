import 'package:flutter/material.dart';

class ImageProduct extends StatelessWidget {
  final String? url;
  const ImageProduct({super.key, this.url});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 2),
      alignment: Alignment.centerLeft,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: SizedBox(
          width: 80,
          height: 80,
          child: url == null
          ? Image(
            image: NetworkImage('https://img.freepik.com/vector-premium/vector-icono-imagen-predeterminado-pagina-imagen-faltante-diseno-sitio-web-o-aplicacion-movil-no-hay-foto-disponible_87543-11093.jpg'),
            fit: BoxFit.fill,
          )
          : FadeInImage(
            placeholder: NetworkImage('https://upload.wikimedia.org/wikipedia/commons/b/b1/Loading_icon.gif'),
            image: NetworkImage(url!),
            fit: BoxFit.fill,
          )
        ),
      ),
    );
  }
}