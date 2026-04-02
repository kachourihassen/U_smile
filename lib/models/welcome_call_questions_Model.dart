// To parse this JSON data, do
//
//     final welcomeCallQuestionsModel = welcomeCallQuestionsModelFromJson(jsonString);

import 'dart:convert';

WelcomeCallQuestionsModel welcomeCallQuestionsModelFromJson(String str) =>
    WelcomeCallQuestionsModel.fromJson(json.decode(str));

String welcomeCallQuestionsModelToJson(WelcomeCallQuestionsModel data) =>
    json.encode(data.toJson());

class WelcomeCallQuestionsModel {
  List<Question>? questions;

  WelcomeCallQuestionsModel({
    this.questions,
  });

  factory WelcomeCallQuestionsModel.fromJson(Map<String, dynamic> json) =>
      WelcomeCallQuestionsModel(
        questions: json["questions"] == null
            ? []
            : List<Question>.from(
                json["questions"]!.map((x) => Question.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "questions": questions == null
            ? []
            : List<dynamic>.from(questions!.map((x) => x.toJson())),
      };
}

class Question {
  int? id;
  String? question;
  String? description;
  String? responseType;
  dynamic image;
  int? mixPartnerId;
  dynamic createdAt;
  dynamic updatedAt;
  List<PredefinedAnswer>? predefinedAnswers;

  Question({
    this.id,
    this.question,
    this.description,
    this.responseType,
    this.image,
    this.mixPartnerId,
    this.createdAt,
    this.updatedAt,
    this.predefinedAnswers,
  });

  factory Question.fromJson(Map<String, dynamic> json) => Question(
        id: json["id"],
        question: json["question"],
        description: json["description"],
        responseType: json["response_type"],
        image: json["image"],
        mixPartnerId: json["mix_partner_id"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        predefinedAnswers: json["predefined_answers"] == null
            ? []
            : List<PredefinedAnswer>.from(json["predefined_answers"]!
                .map((x) => PredefinedAnswer.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "question": question,
        "description": description,
        "response_type": responseType,
        "image": image,
        "mix_partner_id": mixPartnerId,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "predefined_answers": predefinedAnswers == null
            ? []
            : List<dynamic>.from(predefinedAnswers!.map((x) => x.toJson())),
      };
}

class PredefinedAnswer {
  int? id;
  int? welcomeCallQuestionId;
  String? name;
  String? description;
  dynamic createdAt;
  dynamic updatedAt;

  PredefinedAnswer({
    this.id,
    this.welcomeCallQuestionId,
    this.name,
    this.description,
    this.createdAt,
    this.updatedAt,
  });

  factory PredefinedAnswer.fromJson(Map<String, dynamic> json) =>
      PredefinedAnswer(
        id: json["id"],
        welcomeCallQuestionId: json["welcome_call_question_id"],
        name: json["name"],
        description: json["description"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "welcome_call_question_id": welcomeCallQuestionId,
        "name": name,
        "description": description,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
