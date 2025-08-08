import 'package:flutter/material.dart';
import 'package:yes_no_app/config/domain/entities/message.dart';

//Clase de widget para el componente que renderiza los mensajes de la otra persona
class AnotherMessageBubble extends StatelessWidget {
  final Message message;

  const AnotherMessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    //utiliza los temas de diferentes colores
    final colors = Theme.of(context).colorScheme;
    //Utiliza un widget de columna para ir mostrando los mensajes de forma vertical
    return Column(
      //Esta propiedad le indica a la columna que renderice los mensajes a la izquierda
      crossAxisAlignment: CrossAxisAlignment.start,
      //Los hijos que seran renderizados en la columna
      children: [
        //Contenedor del mensaje
        Container(
          //Propiedades de estilos de la burbuja
          decoration: BoxDecoration(
            color: colors.secondary,
            borderRadius: BorderRadius.circular(20),
          ),
          //Pading para separar el contenido dentro de las burbujas
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            //hijo con el mensaje dentro de la burbuja
            child: Text(message.text, style: TextStyle(color: Colors.white)),
          ),
        ),

        //size box que permite separar las burbujas de los mensajes
        SizedBox(height: 5),

        //widget que permite manejar las imagenes
        _ImageBubble(message: message),
      ],
    );
  }
}

//este es un widget que permite manejar las imagenes mostradas en el chat
class _ImageBubble extends StatelessWidget {
final Message message;

  const _ImageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    //Esto permite conocer el tama;o o dimenciones del dispositivo en el que se esta corriendo la app
    final size = MediaQuery.of(context).size;

    //ClipRRect permite personalizar de mejor forma la imagen mostrada
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      //Utiliza un componente de imagen que toma de la api de yes/no y le da altura y longitud
      //segun el tamaño del dispositivo
      child: Image.network(
        message.imageUrl!,
        height: 150,
        width: size.width * 0.5,
        //fit permite ajustar la imagen al contenedor para que se vea mejor
        fit: BoxFit.cover,
        //loadingbuilder permite mostrar mensajes o animaciones mientras el componente de la imagen carga
        loadingBuilder: (context, child, loadingProgress) {
          //El loading builder se construye en tiempo de construccion del programa y permite
          //Mostrar animaciones de progreso antes de que la imagen cargue.
          //Si ya la imagen cargo, retona el child que contiene la imagen
          if (loadingProgress == null) return child;

          //Si la imagen no ha terminado de cargar retona un contenedor con un tama;o similar al de la
          //imagen con un mensaje
          return Container(
            width: size.width * 0.7,
            height: 150,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Text('La otra persona esta escribiendo'),
          );
        },
      ),
    );
  }
}
