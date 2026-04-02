// To parse this JSON data, do
//
//     final lesson = lessonFromJson(jsonString);

import 'dart:convert';

Lesson lessonFromJson(String str) => Lesson.fromJson(json.decode(str));

String lessonToJson(Lesson data) => json.encode(data.toJson());

class Lesson {
  Course? course;

  Lesson({
    this.course,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) => Lesson(
        course: json["course"] == null ? null : Course.fromJson(json["course"]),
      );

  Map<String, dynamic> toJson() => {
        "course": course?.toJson(),
      };
}

class Course {
  int? id;
  int? userId;
  int? lessonId;
  int? position;
  String? name;
  String? body;
  int? visible;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? gradiantStartWhite;
  String? gradiantEndWhite;
  String? gradiantStartBlack;
  String? gradiantEndBlack;
  User? user;
  LessonClass? lesson;
  Translation? translation;

  Course({
    this.id,
    this.userId,
    this.lessonId,
    this.position,
    this.name,
    this.body,
    this.visible,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.gradiantStartWhite,
    this.gradiantEndWhite,
    this.gradiantStartBlack,
    this.gradiantEndBlack,
    this.user,
    this.lesson,
    this.translation,
  });

  factory Course.fromJson(Map<String, dynamic> json) => Course(
        id: json["id"],
        userId: json["user_id"],
        lessonId: json["lesson_id"],
        position: json["position"],
        name: json["name"],
        body: json["body"],
        visible: json["visible"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        gradiantStartWhite: json["gradiant_start_white"],
        gradiantEndWhite: json["gradiant_end_white"],
        gradiantStartBlack: json["gradiant_start_black"],
        gradiantEndBlack: json["gradiant_end_black"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        lesson: json["lesson"] == null
            ? null
            : LessonClass.fromJson(json["lesson"]),
        translation: json["translation"] == null
            ? null
            : Translation.fromJson(json["translation"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "lesson_id": lessonId,
        "position": position,
        "name": name,
        "body": body,
        "visible": visible,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "gradiant_start_white": gradiantStartWhite,
        "gradiant_end_white": gradiantEndWhite,
        "gradiant_start_black": gradiantStartBlack,
        "gradiant_end_black": gradiantEndBlack,
        "user": user?.toJson(),
        "lesson": lesson?.toJson(),
        "translation": translation?.toJson(),
      };
}

class LessonClass {
  int? id;
  int? userId;
  int? languageId;
  String? name;
  String? description;
  int? visible;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  dynamic picture;

  LessonClass({
    this.id,
    this.userId,
    this.languageId,
    this.name,
    this.description,
    this.visible,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.picture,
  });

  factory LessonClass.fromJson(Map<String, dynamic> json) => LessonClass(
        id: json["id"],
        userId: json["user_id"],
        languageId: json["language_id"],
        name: json["name"],
        description: json["description"],
        visible: json["visible"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        picture: json["picture"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "language_id": languageId,
        "name": name,
        "description": description,
        "visible": visible,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "picture": picture,
      };
}

class Translation {
  int? id;
  Data? data;
  String? createdAt;
  String? updatedAt;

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
  List<Body>? body;
  List<Body>? name;

  Data({
    this.body,
    this.name,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        body: json["body"] == null
            ? []
            : List<Body>.from(json["body"]!.map((x) => Body.fromJson(x))),
        name: json["name"] == null
            ? []
            : List<Body>.from(json["name"]!.map((x) => Body.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "body": body == null
            ? []
            : List<dynamic>.from(body!.map((x) => x.toJson())),
        "name": name == null
            ? []
            : List<dynamic>.from(name!.map((x) => x.toJson())),
      };
}

class Body {
  String? value;
  String? codeLangue;
  int? languageId;

  Body({
    this.value,
    this.codeLangue,
    this.languageId,
  });

  factory Body.fromJson(Map<String, dynamic> json) => Body(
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

class User {
  int? id;
  int? odooId;
  String? email;
  String? phone;
  String? userType;
  int? uhubUserId;
  int? usellUserId;
  dynamic firstAuth;
  dynamic freeMembershipMicroPartnerUpdatedAt;
  dynamic freeMembershipMicroPartnerId;
  String? emailVerifiedAt;
  String? phoneVerifiedAt;
  String? sponsorLink;
  dynamic appUserSponsorLink;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  int? optInRewarded;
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
    this.appUserSponsorLink,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.optInRewarded,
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
        appUserSponsorLink: json["app_user_sponsor_link"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        optInRewarded: json["opt_in_rewarded"],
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
        "app_user_sponsor_link": appUserSponsorLink,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "opt_in_rewarded": optInRewarded,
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
  String? number;
  String? stage;
  dynamic box;
  dynamic country;
  int? zipCodeId;
  String? address;
  dynamic cin;
  dynamic selfie;
  dynamic cinRecto;
  dynamic cinVerso;
  dynamic iban;
  dynamic bic;
  dynamic mrz;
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
        mrz: json["mrz"],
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
        "mrz": mrz,
        "score": score,
        "level": level,
        "preferences": preferences?.toJson(),
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "mobile_on_boarding_step": mobileOnBoardingStep,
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
