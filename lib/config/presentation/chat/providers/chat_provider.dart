import 'package:flutter/material.dart';
import 'package:yes_no_app/config/domain/entities/message.dart';
import 'package:yes_no_app/config/helpers/get_yes_no_answer.dart';

/* Clase provider que permite manejar la informacion entre los widgets
hereda de la clase change notifier ya que permite saber cuando se dan cambios en componentes
especificos */

class ChatProvider extends ChangeNotifier {
  //Lista de mensajes actuales a mostrar en la pantalla

  final ScrollController chatScrollController = ScrollController();
  final getYesNoAnswer = GetYesNoAnswer();

  List<Message> messageList = [
    Message(text: 'Hola!', fromWho: FromWho.mine),
    Message(text: 'Como va todo?', fromWho: FromWho.mine),
  ];

  //Metodo que retorna una promesa cuando se termina de enviar el mensaje
  //Se utiliza de forma asincrona ya que depende de peticiones http
  Future<void> sendMessage(String text) async {
    //Si el mensaje esta vacio, no hace nada
    if (text.isEmpty) return;
    //En este caso el metodo utiliza datos ingresados por el usuario, por lo que no es necesario mappearlo
    //Toma la informacion ingresada, crea un objeto mensaje y lo agrega a la lista de mensajes
    final newMessage = Message(text: text, fromWho: FromWho.mine);
    messageList.add(newMessage);

    //Notifica para que la app refresque los widgets necesarios y mostrar los cambios
    notifyListeners();
    //Moves to scroll es el metodo que scrollea al final de la lista cuando se envia un mensaje
    moveScrollToBottom();
    //Si el mensaje termina con un signo de interrogacion, la otra persona responde
    if (text.endsWith('?')) {
      anotherReply();
    }
  }

  //Este metodo crea la respuesta de la otra persona
  //Es asincrona ya que requiere de peticiones http
  Future<void> anotherReply() async {
    //utiliza la clase que realiza una peticion a la api y retorna una respuesta
    final anotherMessage = await getYesNoAnswer.getAnswer();
    //La agrega a la lista, notifica los cambios y realiza el scroll hasta el final
    messageList.add(anotherMessage);
    notifyListeners();
    moveScrollToBottom();
  }

//Este metodo permite mover el scroll de la pantalla al final de la lista cuando se envia un mensaje
  Future<void> moveScrollToBottom() async {
    await Future.delayed(const Duration(milliseconds: 100));
    //Utiliza el widget de ScrollController con la funcion de animateTo para indicar que se debe scrollear
    //al final de la lista
    chatScrollController.animateTo(
      chatScrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }
}
