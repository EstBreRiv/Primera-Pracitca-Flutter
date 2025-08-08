/* //Esta clase funciona para mappear la respuesta http que se reciba y trasformarla en un objeto mensaje
class YesNoModel {
  String answer;
  bool forced;
  String image;

  //Recibe por el constructor las los atributos del mensaje
  YesNoModel({required this.answer, required this.forced, required this.image});

  //Este metodo permite mappear la respuesta que se recibe en formato json
  //Y permite retornar la informacion como un objeto YesNoModel que es un modelo utilizable por la app
  factory YesNoModel.fromJsonMap(Map<String, dynamic> json) => YesNoModel(
    answer: json['answer'],
    forced: json['forced'],
    image: json['image'],
  );
} */

// To parse this JSON data, do
//
//     final yesNoModel = yesNoModelFromJson(jsonString);

import 'dart:convert';

//import 'package:flutter/widgets.dart';
import 'package:yes_no_app/config/domain/entities/message.dart';

YesNoModel yesNoModelFromJson(String str) =>
    YesNoModel.fromJsonMap(json.decode(str));

String yesNoModelToJson(YesNoModel data) => json.encode(data.toJson());

class YesNoModel {
  final String answer;
  final bool forced;
  final String image;

  YesNoModel({required this.answer, required this.forced, required this.image});

  factory YesNoModel.fromJsonMap(Map<String, dynamic> json) => YesNoModel(
    answer: json["answer"],
    forced: json["forced"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "answer": answer,
    "forced": forced,
    "image": image,
  };

  Message toMessageEntity() => Message(
    text: answer == 'yes' ? 'Si' : 'No',
    fromWho: FromWho.other,
    imageUrl: image,
  );
}
