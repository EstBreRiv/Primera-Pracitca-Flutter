import 'package:flutter/material.dart';

//Este widget es para el espacio que sirve para escribir los mensajes
//en este se define su comportamiento y como se ve
class MessageFieldBox extends StatelessWidget {
  final ValueChanged<String> onValue;

  const MessageFieldBox({super.key, required this.onValue});

  @override
  Widget build(BuildContext context) {
    //final colors = Theme.of(context).colorScheme;
    //Este componente ayuda a controlar lo que se escribe en el espacio de textfield
    final textController = TextEditingController();

    //el focus node permite saber cuando abrir o cerrar el teclado, es decir
    //cuando toma o pierde el foco
    final focusNode = FocusNode();

    //Esta propiedad permite definir la forma visual del textfield
    final outlineInputBorder = UnderlineInputBorder(
      borderSide: BorderSide(color: Colors.transparent),
      borderRadius: BorderRadius.circular(20),
    );

    //En este se da mas forma al textfield
    final inputDecoration = InputDecoration(
      //Espacio que se muestra como placeholder
      hintText: 'End your message with a "??"',
      //toma los estilos de los bordes
      enabledBorder: outlineInputBorder,
      //toma el comportamiento del focus
      focusedBorder: outlineInputBorder,
      filled: true,
      //Icono que funciona para enviar mensaje
      suffixIcon: IconButton(
        icon: const Icon(Icons.send_outlined),
        //Cuando es precionado utiliza el textcontroller para obtener el valor
        //de lo que se escribio en el textfield, imprimirlo en consola y por ultimo limpiar el textfield
        onPressed: () {
          final textValue = textController.value.text;
          textController.clear();
          onValue(textValue);
        },
      ),
    );

    return TextFormField(
      onTapOutside: (event) {
        focusNode.unfocus();
      },
      focusNode: focusNode,
      controller: textController,
      decoration: inputDecoration,
      onFieldSubmitted: (value) {
        textController.clear();
        focusNode.requestFocus();
        onValue(value);
      },
    );
  }
}
