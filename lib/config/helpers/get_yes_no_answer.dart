import 'package:dio/dio.dart';
import 'package:yes_no_app/config/domain/entities/message.dart';
import 'package:yes_no_app/infrastructure/models/yes_no_model.dart';

//Esta clase permite enviar un Get al api y recibir una respues utilizando el paquete Dio
class GetYesNoAnswer {
  //Se crea una instancia de Dio
  final _dio = Dio();
  //Se crea el metodo asincrono para hacer la peticion y retornar el mensaje cuando se reciba una
  //respuesta
  Future<Message> getAnswer() async {
    final responde = await _dio.get('http://yesno.wtf/api');

    //Utiliza la clase mapper para transformar la respuesta Json a un modelo utilizable
    final yesNoModel = YesNoModel.fromJsonMap(responde.data);

    //Retorna un objeto mensaje con la informacion obtenida
    return yesNoModel.toMessageEntity();
  }
}
