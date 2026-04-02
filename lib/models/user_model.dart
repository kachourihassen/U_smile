import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  final User? user;
  final String? token;
  final String? message;

  UserModel({
    this.user,
    this.token,
    this.message,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        token: json["token"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "user": user?.toJson(),
        "token": token,
        "message": message,
      };
}

class User {
  final String? existLead;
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
  final DateTime? emailVerifiedAt;
  final DateTime? phoneVerifiedAt;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? starterSurvey;
  final Profile? profile;
  final Level? level;
  final List<Role>? roles;

  User({
    this.existLead,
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
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.starterSurvey,
    this.profile,
    this.level,
    this.roles,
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
        emailVerifiedAt: json["email_verified_at"] == null
            ? null
            : DateTime.parse(json["email_verified_at"]),
        phoneVerifiedAt: json["phone_verified_at"] == null
            ? null
            : DateTime.parse(json["phone_verified_at"]),
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        starterSurvey: json["starter_survey"],
        profile:
            json["profile"] == null ? null : Profile.fromJson(json["profile"]),
        level: json["level"] == null ? null : Level.fromJson(json["level"]),
        roles: json["roles"] == null
            ? []
            : List<Role>.from(json["roles"]!.map((x) => Role.fromJson(x))),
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
        "email_verified_at": emailVerifiedAt?.toIso8601String(),
        "phone_verified_at": phoneVerifiedAt?.toIso8601String(),
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "starter_survey": starterSurvey,
        "profile": profile?.toJson(),
        "level": level?.toJson(),
        "roles": roles == null
            ? []
            : List<dynamic>.from(roles!.map((x) => x.toJson())),
      };
}

class Level {
  final int? id;
  final int? userId;
  final String? name;
  final String? description;
  final int? position;
  final int? hasReward;
  final String? reward;
  final dynamic medal;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;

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
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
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
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class Profile {
  final int? id;
  final int? userId;
  final String? lastName;
  final String? firstName;
  late String? image;
  final DateTime? birthDate;
  final String? sex;
  final String? habitationType;
  final String? number;
  final dynamic stage;
  final dynamic box;
  final dynamic country;
  final int? zipCodeId;
  final String? address;
  late String? cin;
  late String? selfie;
  late String? cinRecto;
  late String? cinVerso;
  final String? iban;
  final String? bic;
  final dynamic mrz;
  final int? score;
  final int? level;
  final Preferences? preferences;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final dynamic mobileOnBoardingStep;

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
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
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
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "mobile_on_boarding_step": mobileOnBoardingStep,
      };
}

class Preferences {
  final String? language;
  final bool? appTour;

  Preferences({
    this.language,
    this.appTour,
  });

  factory Preferences.fromJson(Map<String, dynamic> json) => Preferences(
        language: json["language"],
        appTour: json["app_tour"],
      );

  Map<String, dynamic> toJson() => {
        "language": language,
        "app_tour": appTour,
      };
}

// class Preferences {
//   final String? language;

//   Preferences({
//     this.language,
//   });

//   factory Preferences.fromJson(Map<String, dynamic> json) => Preferences(
//         language: json["language"],
//       );

//   Map<String, dynamic> toJson() => {
//         "language": language,
//       };
// }

class Role {
  final int? id;
  final String? name;
  final String? guardName;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Pivot? pivot;

  Role({
    this.id,
    this.name,
    this.guardName,
    this.createdAt,
    this.updatedAt,
    this.pivot,
  });

  factory Role.fromJson(Map<String, dynamic> json) => Role(
        id: json["id"],
        name: json["name"],
        guardName: json["guard_name"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        pivot: json["pivot"] == null ? null : Pivot.fromJson(json["pivot"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "guard_name": guardName,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "pivot": pivot?.toJson(),
      };
}

class Pivot {
  final int? modelId;
  final int? roleId;
  final String? modelType;

  Pivot({
    this.modelId,
    this.roleId,
    this.modelType,
  });

  factory Pivot.fromJson(Map<String, dynamic> json) => Pivot(
        modelId: json["model_id"],
        roleId: json["role_id"],
        modelType: json["model_type"],
      );

  Map<String, dynamic> toJson() => {
        "model_id": modelId,
        "role_id": roleId,
        "model_type": modelType,
      };
}
