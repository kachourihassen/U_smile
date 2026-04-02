// import 'dart:convert';

// Surveys surveysFromJson(String str) => Surveys.fromJson(json.decode(str));

// String surveysToJson(Surveys data) => json.encode(data.toJson());

// class Surveys {
//   int? id;
//   int? userId;
//   String? name;
//   String? description;
//   int? hasReward;
//   String? reward;
//   String? validation;
//   dynamic deletedAt;
//   String? createdAt;
//   String? updatedAt;
//   int? slidesCount;
//   dynamic lastReponseSlide;
//   List<Slide>? slides;

//   Surveys({
//     this.id,
//     this.userId,
//     this.name,
//     this.description,
//     this.hasReward,
//     this.reward,
//     this.validation,
//     this.deletedAt,
//     this.createdAt,
//     this.updatedAt,
//     this.slidesCount,
//     this.lastReponseSlide,
//     this.slides,
//   });

//   factory Surveys.fromJson(Map<String, dynamic> json) => Surveys(
//         id: json["id"],
//         userId: json["user_id"],
//         name: json["name"],
//         description: json["description"],
//         hasReward: json["has_reward"],
//         reward: json["reward"],
//         validation: json["validation"],
//         deletedAt: json["deleted_at"],
//         createdAt: json["created_at"],
//         updatedAt: json["updated_at"],
//         slidesCount: json["slides_count"],
//         lastReponseSlide: json["last_reponse_slide"],
//         slides: json["slides"] == null
//             ? []
//             : List<Slide>.from(json["slides"]!.map((x) => Slide.fromJson(x))),
//       );

//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "user_id": userId,
//         "name": name,
//         "description": description,
//         "has_reward": hasReward,
//         "reward": reward,
//         "validation": validation,
//         "deleted_at": deletedAt,
//         "created_at": createdAt,
//         "updated_at": updatedAt,
//         "slides_count": slidesCount,
//         "last_reponse_slide": lastReponseSlide,
//         "slides": slides == null
//             ? []
//             : List<dynamic>.from(slides!.map((x) => x.toJson())),
//       };
// }

// class Slide {
//   int? id;
//   int? userId;
//   int? position;
//   String? name;
//   String? description;
//   int? surveyId;
//   int? slideTypeId;
//   String? dataType;
//   dynamic deletedAt;
//   String? createdAt;
//   String? updatedAt;

//   Slide({
//     this.id,
//     this.userId,
//     this.position,
//     this.name,
//     this.description,
//     this.surveyId,
//     this.slideTypeId,
//     this.dataType,
//     this.deletedAt,
//     this.createdAt,
//     this.updatedAt,
//   });

//   factory Slide.fromJson(Map<String, dynamic> json) => Slide(
//         id: json["id"],
//         userId: json["user_id"],
//         position: json["position"],
//         name: json["name"],
//         description: json["description"],
//         surveyId: json["survey_id"],
//         slideTypeId: json["slide_type_id"],
//         dataType: json["data_type"],
//         deletedAt: json["deleted_at"],
//         createdAt: json["created_at"],
//         updatedAt: json["updated_at"],
//       );

//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "user_id": userId,
//         "position": position,
//         "name": name,
//         "description": description,
//         "survey_id": surveyId,
//         "slide_type_id": slideTypeId,
//         "data_type": dataType,
//         "deleted_at": deletedAt,
//         "created_at": createdAt,
//         "updated_at": updatedAt,
//       };
// }

// To parse this JSON data, do
//
//     final surveys = surveysFromJson(jsonString);

import 'dart:convert';

Surveys surveysFromJson(String str) => Surveys.fromJson(json.decode(str));

String surveysToJson(Surveys data) => json.encode(data.toJson());

class Surveys {
  final int? id;
  final int? userId;
  final String? name;
  final String? description;
  final int? hasReward;
  final dynamic reward;
  final String? validation;
  final dynamic deletedAt;
  final dynamic createdAt;
  final dynamic updatedAt;
  final int? slidesCount;
  final dynamic lastReponseSlide;
  final User? user;
  final List<Slide>? slides;
  final QuestContent? questContent;
  final Translation? translation;

  Surveys({
    this.id,
    this.userId,
    this.name,
    this.description,
    this.hasReward,
    this.reward,
    this.validation,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.slidesCount,
    this.lastReponseSlide,
    this.user,
    this.slides,
    this.questContent,
    this.translation,
  });

  factory Surveys.fromJson(Map<String, dynamic> json) => Surveys(
        id: json["id"],
        userId: json["user_id"],
        name: json["name"],
        description: json["description"],
        hasReward: json["has_reward"],
        reward: json["reward"],
        validation: json["validation"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        slidesCount: json["slides_count"],
        lastReponseSlide: json["last_reponse_slide"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        slides: json["slides"] == null
            ? []
            : List<Slide>.from(json["slides"]!.map((x) => Slide.fromJson(x))),
        questContent: json["quest_content"] == null
            ? null
            : QuestContent.fromJson(json["quest_content"]),
        translation: json["translation"] == null
            ? null
            : Translation.fromJson(json["translation"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "name": name,
        "description": description,
        "has_reward": hasReward,
        "reward": reward,
        "validation": validation,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "slides_count": slidesCount,
        "last_reponse_slide": lastReponseSlide,
        "user": user?.toJson(),
        "slides": slides == null
            ? []
            : List<dynamic>.from(slides!.map((x) => x.toJson())),
        "quest_content": questContent?.toJson(),
        "translation": translation?.toJson(),
      };
}

class QuestContent {
  final int? id;
  final int? userId;
  final String? name;
  final String? description;
  final int? questId;
  final int? surveyId;
  final dynamic questCustomActionId;
  final dynamic lessonId;
  final String? type;
  final dynamic value;
  final dynamic requiredLeadsCount;
  final dynamic deletedAt;
  final String? createdAt;
  final String? updatedAt;
  final Translation? translation;

  QuestContent({
    this.id,
    this.userId,
    this.name,
    this.description,
    this.questId,
    this.surveyId,
    this.questCustomActionId,
    this.lessonId,
    this.type,
    this.value,
    this.requiredLeadsCount,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.translation,
  });

  factory QuestContent.fromJson(Map<String, dynamic> json) => QuestContent(
        id: json["id"],
        userId: json["user_id"],
        name: json["name"],
        description: json["description"],
        questId: json["quest_id"],
        surveyId: json["survey_id"],
        questCustomActionId: json["quest_custom_action_id"],
        lessonId: json["lesson_id"],
        type: json["type"],
        value: json["value"],
        requiredLeadsCount: json["required_leads_count"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        translation: json["translation"] == null
            ? null
            : Translation.fromJson(json["translation"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "name": name,
        "description": description,
        "quest_id": questId,
        "survey_id": surveyId,
        "quest_custom_action_id": questCustomActionId,
        "lesson_id": lessonId,
        "type": type,
        "value": value,
        "required_leads_count": requiredLeadsCount,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "translation": translation?.toJson(),
      };
}

class Translation {
  final int? id;
  final Data? data;
  final String? createdAt;
  final String? updatedAt;

  Translation({
    this.id,
    this.data,
    this.createdAt,
    this.updatedAt,
  });

  factory Translation.fromJson(Map<String, dynamic> json) => Translation(
        id: json["id"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "data": data?.toJson(),
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class Data {
  final List<Description>? name;
  final List<Description>? description;

  Data({
    this.name,
    this.description,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        name: json["name"] == null
            ? []
            : List<Description>.from(
                json["name"]!.map((x) => Description.fromJson(x))),
        description: json["description"] == null
            ? []
            : List<Description>.from(
                json["description"]!.map((x) => Description.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name == null
            ? []
            : List<dynamic>.from(name!.map((x) => x.toJson())),
        "description": description == null
            ? []
            : List<dynamic>.from(description!.map((x) => x.toJson())),
      };
}

class Description {
  final String? value;
  final String? codeLangue;
  final int? languageId;

  Description({
    this.value,
    this.codeLangue,
    this.languageId,
  });

  factory Description.fromJson(Map<String, dynamic> json) => Description(
        value: json["value"],
        codeLangue: json["code_langue"],
        languageId: json["language_id"],
      );

  Map<String, dynamic> toJson() => {
        "value": value,
        "code_langue": codeLangue,
        "language_id": languageId,
      };
}

class Slide {
  final int? id;
  final int? userId;
  final int? position;
  final String? name;
  final String? description;
  final int? surveyId;
  final int? slideTypeId;
  final String? dataType;
  final dynamic deletedAt;
  final String? createdAt;
  final String? updatedAt;
  final Translation? translation;
  final Type? type;
  final dynamic condition;
  final dynamic conditionalSlide;
  final List<PredefinedAnswer>? predefinedAnswers;
  final dynamic file;

  Slide({
    this.id,
    this.userId,
    this.position,
    this.name,
    this.description,
    this.surveyId,
    this.slideTypeId,
    this.dataType,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.translation,
    this.type,
    this.condition,
    this.conditionalSlide,
    this.predefinedAnswers,
    this.file,
  });

  factory Slide.fromJson(Map<String, dynamic> json) => Slide(
        id: json["id"],
        userId: json["user_id"],
        position: json["position"],
        name: json["name"],
        description: json["description"],
        surveyId: json["survey_id"],
        slideTypeId: json["slide_type_id"],
        dataType: json["data_type"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        translation: json["translation"] == null
            ? null
            : Translation.fromJson(json["translation"]),
        type: json["type"] == null ? null : Type.fromJson(json["type"]),
        condition: json["condition"],
        conditionalSlide: json["conditional_slide"],
        predefinedAnswers: json["predefined_answers"] == null
            ? []
            : List<PredefinedAnswer>.from(json["predefined_answers"]!
                .map((x) => PredefinedAnswer.fromJson(x))),
        file: json["file"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "position": position,
        "name": name,
        "description": description,
        "survey_id": surveyId,
        "slide_type_id": slideTypeId,
        "data_type": dataType,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "translation": translation?.toJson(),
        "type": type?.toJson(),
        "condition": condition,
        "conditional_slide": conditionalSlide,
        "predefined_answers": predefinedAnswers == null
            ? []
            : List<dynamic>.from(predefinedAnswers!.map((x) => x.toJson())),
        "file": file,
      };
}

class PredefinedAnswer {
  final int? id;
  final String? name;
  final String? description;
  final int? slideId;
  final dynamic deletedAt;
  final String? createdAt;
  final String? updatedAt;
  final Translation? translation;
  final dynamic file;

  PredefinedAnswer({
    this.id,
    this.name,
    this.description,
    this.slideId,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.translation,
    this.file,
  });

  factory PredefinedAnswer.fromJson(Map<String, dynamic> json) =>
      PredefinedAnswer(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        slideId: json["slide_id"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        translation: json["translation"] == null
            ? null
            : Translation.fromJson(json["translation"]),
        file: json["file"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "slide_id": slideId,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "translation": translation?.toJson(),
        "file": file,
      };
}

class Type {
  final int? id;
  final String? name;
  final String? description;
  final dynamic deletedAt;
  final String? createdAt;
  final String? updatedAt;

  Type({
    this.id,
    this.name,
    this.description,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory Type.fromJson(Map<String, dynamic> json) => Type(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class User {
  final int? id;
  final dynamic odooId;
  final String? email;
  final String? phone;
  final String? userType;
  final dynamic uhubUserId;
  final dynamic usellUserId;
  final int? firstAuth;
  final dynamic freeMembershipMicroPartnerUpdatedAt;
  final dynamic freeMembershipMicroPartnerId;
  final String? emailVerifiedAt;
  final String? phoneVerifiedAt;
  final dynamic sponsorLink;
  final dynamic deletedAt;
  final String? createdAt;
  final String? updatedAt;
  final String? starterSurvey;
  final dynamic profile;
  final dynamic level;

  User({
    this.id,
    this.odooId,
    this.email,
    this.phone,
    this.userType,
    this.uhubUserId,
    this.usellUserId,
    this.firstAuth,
    this.freeMembershipMicroPartnerUpdatedAt,
    this.freeMembershipMicroPartnerId,
    this.emailVerifiedAt,
    this.phoneVerifiedAt,
    this.sponsorLink,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.starterSurvey,
    this.profile,
    this.level,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        odooId: json["odoo_id"],
        email: json["email"],
        phone: json["phone"],
        userType: json["user_type"],
        uhubUserId: json["uhub_user_id"],
        usellUserId: json["usell_user_id"],
        firstAuth: json["first_auth"],
        freeMembershipMicroPartnerUpdatedAt:
            json["free_membership_micro_partner_updated_at"],
        freeMembershipMicroPartnerId: json["free_membership_micro_partner_id"],
        emailVerifiedAt: json["email_verified_at"],
        phoneVerifiedAt: json["phone_verified_at"],
        sponsorLink: json["sponsor_link"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        starterSurvey: json["starter_survey"],
        profile: json["profile"],
        level: json["level"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "odoo_id": odooId,
        "email": email,
        "phone": phone,
        "user_type": userType,
        "uhub_user_id": uhubUserId,
        "usell_user_id": usellUserId,
        "first_auth": firstAuth,
        "free_membership_micro_partner_updated_at":
            freeMembershipMicroPartnerUpdatedAt,
        "free_membership_micro_partner_id": freeMembershipMicroPartnerId,
        "email_verified_at": emailVerifiedAt,
        "phone_verified_at": phoneVerifiedAt,
        "sponsor_link": sponsorLink,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "starter_survey": starterSurvey,
        "profile": profile,
        "level": level,
      };
}
