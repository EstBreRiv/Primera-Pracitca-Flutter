/* Se agrego una enidad mensaje para poder controlar todos los mensajes y su contenido 
a traves de la app, se esta utilizando un paquete llamado provider que funciona como puente
entre los widgets para manejar la informacion ya que los widgets son staless */

//Enum que permite saber de quien es el mensaje
enum FromWho { mine, other }

//Clase mensaje con el texto, una url de imagen opcional y un indicador de a quien pertenece el mensaje
class Message {
  final String text;
  final String? imageUrl;
  final FromWho fromWho;

  //Contructor de la clase
  Message({required this.text, this.imageUrl, required this.fromWho});
}
