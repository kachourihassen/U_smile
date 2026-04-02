// To parse this JSON data, do
//
//     final slides = slidesFromJson(jsonString);

import 'dart:convert';

Slides slidesFromJson(String str) => Slides.fromJson(json.decode(str));

String slidesToJson(Slides data) => json.encode(data.toJson());

class Slides {
  Slide? slide;

  Slides({
    this.slide,
  });

  factory Slides.fromJson(Map<String, dynamic> json) => Slides(
        slide: json["slide"] == null ? null : Slide.fromJson(json["slide"]),
      );

  Map<String, dynamic> toJson() => {
        "slide": slide?.toJson(),
      };
}

class Slide {
  int? id;
  int? userId;
  int? position;
  String? name;
  String? description;
  int? surveyId;
  int? slideTypeId;
  String? dataType;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  User? user;
  Survey? survey;
  Type? type;
  dynamic condition;
  dynamic conditionalSlide;
  List<PredefinedAnswer>? predefinedAnswers;
  dynamic file;
  SurveyTranslation? translation;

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
    this.user,
    this.survey,
    this.type,
    this.condition,
    this.conditionalSlide,
    this.predefinedAnswers,
    this.file,
    this.translation,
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
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        survey: json["survey"] == null ? null : Survey.fromJson(json["survey"]),
        type: json["type"] == null ? null : Type.fromJson(json["type"]),
        condition: json["condition"],
        conditionalSlide: json["conditional_slide"],
        predefinedAnswers: json["predefined_answers"] == null
            ? []
            : List<PredefinedAnswer>.from(json["predefined_answers"]!
                .map((x) => PredefinedAnswer.fromJson(x))),
        file: json["file"],
        translation: json["translation"] == null
            ? null
            : SurveyTranslation.fromJson(json["translation"]),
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
        "user": user?.toJson(),
        "survey": survey?.toJson(),
        "type": type?.toJson(),
        "condition": condition,
        "conditional_slide": conditionalSlide,
        "predefined_answers": predefinedAnswers == null
            ? []
            : List<dynamic>.from(predefinedAnswers!.map((x) => x.toJson())),
        "file": file,
        "translation": translation?.toJson(),
      };
}

class PredefinedAnswer {
  int? id;
  String? name;
  dynamic description;
  int? slideId;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  PredefinedAnswerTranslation? translation;
  FileClass? file;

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
            : PredefinedAnswerTranslation.fromJson(json["translation"]),
        file: json["file"] == null ? null : FileClass.fromJson(json["file"]),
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
        "file": file?.toJson(),
      };
}

class FileClass {
  int? id;
  String? path;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  FileClass({
    this.id,
    this.path,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory FileClass.fromJson(Map<String, dynamic> json) => FileClass(
        id: json["id"],
        path: json["path"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "path": path,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class PredefinedAnswerTranslation {
  int? id;
  PurpleData? data;
  String? createdAt;
  String? updatedAt;

  PredefinedAnswerTranslation({
    this.id,
    this.data,
    this.createdAt,
    this.updatedAt,
  });

  factory PredefinedAnswerTranslation.fromJson(Map<String, dynamic> json) =>
      PredefinedAnswerTranslation(
        id: json["id"],
        data: json["data"] == null ? null : PurpleData.fromJson(json["data"]),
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

class PurpleData {
  List<Description>? name;
  List<dynamic>? description;

  PurpleData({
    this.name,
    this.description,
  });

  factory PurpleData.fromJson(Map<String, dynamic> json) => PurpleData(
        name: json["name"] == null
            ? []
            : List<Description>.from(
                json["name"]!.map((x) => Description.fromJson(x))),
        description: json["description"] == null
            ? []
            : List<dynamic>.from(json["description"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "name": name == null
            ? []
            : List<dynamic>.from(name!.map((x) => x.toJson())),
        "description": description == null
            ? []
            : List<dynamic>.from(description!.map((x) => x)),
      };
}

class Description {
  String? value;
  String? codeLangue;
  int? languageId;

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

class Survey {
  int? id;
  int? userId;
  String? name;
  String? description;
  int? hasReward;
  String? reward;
  String? validation;
  dynamic deletedAt;
  dynamic createdAt;
  dynamic updatedAt;
  SurveyTranslation? translation;

  Survey({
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
    this.translation,
  });

  factory Survey.fromJson(Map<String, dynamic> json) => Survey(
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
        translation: json["translation"] == null
            ? null
            : SurveyTranslation.fromJson(json["translation"]),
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
        "translation": translation?.toJson(),
      };
}

class SurveyTranslation {
  int? id;
  FluffyData? data;
  String? createdAt;
  String? updatedAt;

  SurveyTranslation({
    this.id,
    this.data,
    this.createdAt,
    this.updatedAt,
  });

  factory SurveyTranslation.fromJson(Map<String, dynamic> json) =>
      SurveyTranslation(
        id: json["id"],
        data: json["data"] == null ? null : FluffyData.fromJson(json["data"]),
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

class FluffyData {
  List<Description>? name;
  List<Description>? description;

  FluffyData({
    this.name,
    this.description,
  });

  factory FluffyData.fromJson(Map<String, dynamic> json) => FluffyData(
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

class Type {
  int? id;
  String? name;
  String? description;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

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
  int? id;
  dynamic odooId;
  String? email;
  String? phone;
  String? userType;
  int? uhubUserId;
  int? usellUserId;
  dynamic firstAuth;
  dynamic freeMembershipMicroPartnerUpdatedAt;
  dynamic freeMembershipMicroPartnerId;
  dynamic emailVerifiedAt;
  dynamic phoneVerifiedAt;
  String? sponsorLink;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? starterSurvey;
  Profile? profile;
  Level? level;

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
        profile:
            json["profile"] == null ? null : Profile.fromJson(json["profile"]),
        level: json["level"] == null ? null : Level.fromJson(json["level"]),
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
        "profile": profile?.toJson(),
        "level": level?.toJson(),
      };
}

class Level {
  int? id;
  int? userId;
  String? name;
  String? description;
  int? position;
  int? hasReward;
  String? reward;
  dynamic medal;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  Level({
    this.id,
    this.userId,
    this.name,
    this.description,
    this.position,
    this.hasReward,
    this.reward,
    this.medal,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory Level.fromJson(Map<String, dynamic> json) => Level(
        id: json["id"],
        userId: json["user_id"],
        name: json["name"],
        description: json["description"],
        position: json["position"],
        hasReward: json["has_reward"],
        reward: json["reward"],
        medal: json["medal"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "name": name,
        "description": description,
        "position": position,
        "has_reward": hasReward,
        "reward": reward,
        "medal": medal,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class Profile {
  int? id;
  int? userId;
  String? lastName;
  String? firstName;
  dynamic image;
  DateTime? birthDate;
  String? sex;
  String? habitationType;
  dynamic number;
  dynamic stage;
  dynamic box;
  dynamic country;
  dynamic zipCodeId;
  dynamic address;
  String? cin;
  String? selfie;
  String? cinRecto;
  String? cinVerso;
  String? iban;
  String? bic;
  Mrz? mrz;
  int? score;
  int? level;
  Preferences? preferences;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  dynamic mobileOnBoardingStep;

  Profile({
    this.id,
    this.userId,
    this.lastName,
    this.firstName,
    this.image,
    this.birthDate,
    this.sex,
    this.habitationType,
    this.number,
    this.stage,
    this.box,
    this.country,
    this.zipCodeId,
    this.address,
    this.cin,
    this.selfie,
    this.cinRecto,
    this.cinVerso,
    this.iban,
    this.bic,
    this.mrz,
    this.score,
    this.level,
    this.preferences,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.mobileOnBoardingStep,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        id: json["id"],
        userId: json["user_id"],
        lastName: json["last_name"],
        firstName: json["first_name"],
        image: json["image"],
        birthDate: json["birth_date"] == null
            ? null
            : DateTime.parse(json["birth_date"]),
        sex: json["sex"],
        habitationType: json["habitation_type"],
        number: json["number"],
        stage: json["stage"],
        box: json["box"],
        country: json["country"],
        zipCodeId: json["zip_code_id"],
        address: json["address"],
        cin: json["cin"],
        selfie: json["selfie"],
        cinRecto: json["cin_recto"],
        cinVerso: json["cin_verso"],
        iban: json["iban"],
        bic: json["bic"],
        mrz: json["mrz"] == null ? null : Mrz.fromJson(json["mrz"]),
        score: json["score"],
        level: json["level"],
        preferences: json["preferences"] == null
            ? null
            : Preferences.fromJson(json["preferences"]),
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        mobileOnBoardingStep: json["mobile_on_boarding_step"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "last_name": lastName,
        "first_name": firstName,
        "image": image,
        "birth_date":
            "${birthDate!.year.toString().padLeft(4, '0')}-${birthDate!.month.toString().padLeft(2, '0')}-${birthDate!.day.toString().padLeft(2, '0')}",
        "sex": sex,
        "habitation_type": habitationType,
        "number": number,
        "stage": stage,
        "box": box,
        "country": country,
        "zip_code_id": zipCodeId,
        "address": address,
        "cin": cin,
        "selfie": selfie,
        "cin_recto": cinRecto,
        "cin_verso": cinVerso,
        "iban": iban,
        "bic": bic,
        "mrz": mrz?.toJson(),
        "score": score,
        "level": level,
        "preferences": preferences?.toJson(),
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "mobile_on_boarding_step": mobileOnBoardingStep,
      };
}

class Mrz {
  String? sex;
  String? lastName;
  String? firstName;
  String? dateOfBirth;
  String? nationality;
  String? documentType;
  String? documentNumber;
  String? documentExpiration;

  Mrz({
    this.sex,
    this.lastName,
    this.firstName,
    this.dateOfBirth,
    this.nationality,
    this.documentType,
    this.documentNumber,
    this.documentExpiration,
  });

  factory Mrz.fromJson(Map<String, dynamic> json) => Mrz(
        sex: json["sex"],
        lastName: json["lastName"],
        firstName: json["firstName"],
        dateOfBirth: json["dateOfBirth"],
        nationality: json["nationality"],
        documentType: json["documentType"],
        documentNumber: json["documentNumber"],
        documentExpiration: json["documentExpiration"],
      );

  Map<String, dynamic> toJson() => {
        "sex": sex,
        "lastName": lastName,
        "firstName": firstName,
        "dateOfBirth": dateOfBirth,
        "nationality": nationality,
        "documentType": documentType,
        "documentNumber": documentNumber,
        "documentExpiration": documentExpiration,
      };
}

class Preferences {
  String? language;

  Preferences({
    this.language,
  });

  factory Preferences.fromJson(Map<String, dynamic> json) => Preferences(
        language: json["language"],
      );

  Map<String, dynamic> toJson() => {
        "language": language,
      };
}
