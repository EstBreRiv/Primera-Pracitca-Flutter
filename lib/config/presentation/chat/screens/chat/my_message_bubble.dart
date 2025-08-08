import 'package:flutter/material.dart';
import 'package:yes_no_app/config/domain/entities/message.dart';

//Clase que permite renderizar mis mensajes
class MyMessageBubble extends StatelessWidget {
  const MyMessageBubble({super.key, required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    //utiliza el componente de columna para renderizar los mensajes de forma vertical
    return Column(
      //esta propiedad permite renderizar mis mensajes a la derecha del componente
      crossAxisAlignment: CrossAxisAlignment.end,
      //los hijos son los mensajes que se renderizan en la columna
      children: [
        //Contenedor del mensaje
        Container(
          //Propiedades de estilos de la burbuja
          decoration: BoxDecoration(
            color: colors.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          //Pading para separar el contenido dentro de las burbujas
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            //hijo con el mensaje dentro de la burbuja
            child: Text(
              message.text,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
        //este componente sirve para separar las burbujas de los mensajes
        SizedBox(height: 10),
      ],
    );
  }
}
