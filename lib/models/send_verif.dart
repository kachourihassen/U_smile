import 'dart:convert';

Verif verifFromJson(String str) => Verif.fromJson(json.decode(str));

String verifToJson(Verif data) => json.encode(data.toJson());

class Verif {
  String? message;

  Verif({
    this.message,
  });

  factory Verif.fromJson(Map<String, dynamic> json) => Verif(
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
      };
}
