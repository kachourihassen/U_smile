import 'dart:convert';

Leadlist leadlistFromJson(String str) => Leadlist.fromJson(json.decode(str));

String leadlistToJson(Leadlist data) => json.encode(data.toJson());

class Leadlist {
  int? currentPage;
  List<Datum>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  Leadlist({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory Leadlist.fromJson(Map<String, dynamic> json) => Leadlist(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: json["links"] == null
            ? null
            : List<Link>.from(json["links"].map((x) => Link.fromJson(x))),
        nextPageUrl: json["next_page_url"],
        path: json["path"],
        perPage: json["per_page"],
        prevPageUrl: json["prev_page_url"],
        to: json["to"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "first_page_url": firstPageUrl,
        "from": from,
        "last_page": lastPage,
        "last_page_url": lastPageUrl,
        "links": links == null
            ? []
            : List<dynamic>.from(links!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
        "path": path,
        "per_page": perPage,
        "prev_page_url": prevPageUrl,
        "to": to,
        "total": total,
      };
}

class Datum {
  int? id;
  int? userId;
  int? sponsorId;
  dynamic odooId;
  List<dynamic>? interestedIn;
  LeadStatus? leadStatus;
  String? invitationToken;
  InvitationStatus? invitationStatus;
  int? optIn;
  DateTime? optInAt;
  String? remarks;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  Account? account;
  List<Sponsor>? sponsors;

  Datum({
    this.id,
    this.userId,
    this.sponsorId,
    this.odooId,
    this.interestedIn,
    this.leadStatus,
    this.invitationToken,
    this.invitationStatus,
    this.optIn,
    this.optInAt,
    this.remarks,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.account,
    this.sponsors,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        userId: json["user_id"],
        sponsorId: json["sponsor_id"],
        odooId: json["odoo_id"],
        interestedIn: json["interested_in"] == null
            ? []
            : List<dynamic>.from(json["interested_in"].map((x) => x)),
        leadStatus: leadStatusValues.map[json["lead_status"]],
        invitationToken: json["invitation_token"],
        invitationStatus: invitationStatusValues.map[json["invitation_status"]],
        optIn: json["opt_in"],
        optInAt: json["opt_in_at"] == null
            ? null
            : DateTime.parse(json["opt_in_at"]),
        remarks: json["remarks"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        account:
            json["account"] == null ? null : Account.fromJson(json["account"]),
        sponsors: json["sponsors"] == null
            ? []
            : List<Sponsor>.from(
                json["sponsors"].map((x) => Sponsor.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "sponsor_id": sponsorId,
        "odoo_id": odooId,
        "interested_in": interestedIn == null
            ? []
            : List<dynamic>.from(interestedIn!.map((x) => x)),
        "lead_status": leadStatusValues.reverse[leadStatus],
        "invitation_token": invitationToken,
        "invitation_status": invitationStatusValues.reverse[invitationStatus],
        "opt_in": optIn,
        "opt_in_at": optInAt?.toIso8601String(),
        "remarks": remarks,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "account": account?.toJson(),
        "sponsors": sponsors == null
            ? []
            : List<dynamic>.from(sponsors!.map((x) => x.toJson())),
      };
}

class Account {
  int? id;
  dynamic odooId;
  String? email;
  String? phone;
  UserType? userType;
  dynamic uhubUserId;
  dynamic usellUserId;
  int? firstAuth;
  dynamic freeMembershipMicroPartnerUpdatedAt;
  dynamic freeMembershipMicroPartnerId;
  DateTime? emailVerifiedAt;
  DateTime? phoneVerifiedAt;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? validated;
  StarterSurvey? starterSurvey;
  Profile? profile;
  Level? level;

  Account({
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
    this.validated,
    this.starterSurvey,
    this.profile,
    this.level,
  });

  factory Account.fromJson(Map<String, dynamic> json) => Account(
        id: json["id"],
        odooId: json["odoo_id"],
        email: json["email"],
        phone: json["phone"],
        userType: userTypeValues.map[json["user_type"]],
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
        validated: json["validated"],
        starterSurvey: starterSurveyValues.map[json["starter_survey"]],
        profile:
            json["profile"] == null ? null : Profile.fromJson(json["profile"]),
        level: json["level"] == null ? null : Level.fromJson(json["level"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "odoo_id": odooId,
        "email": email,
        "phone": phone,
        "user_type": userTypeValues.reverse[userType],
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
        "validated": validated,
        "starter_survey": starterSurveyValues.reverse[starterSurvey],
        "profile": profile?.toJson(),
        "level": level?.toJson(),
      };
}

class Level {
  int? id;
  int? userId;
  Name? name;
  Description? description;
  int? position;
  int? hasReward;
  String? reward;
  dynamic medal;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;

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
        name: nameValues.map[json["name"]],
        description: descriptionValues.map[json["description"]],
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
        "name": nameValues.reverse[name],
        "description": descriptionValues.reverse[description],
        "position": position,
        "has_reward": hasReward,
        "reward": reward,
        "medal": medal,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

enum Description { LEVEL_1_DESCRIPTION, LEVEL_2_DESCRIPTION, NIVEAU_4 }

final descriptionValues = EnumValues({
  "level_1_description": Description.LEVEL_1_DESCRIPTION,
  "level_2_description": Description.LEVEL_2_DESCRIPTION,
  "niveau 4": Description.NIVEAU_4
});

enum Name { LEVEL_1, LEVEL_2, NIVEAU_4 }

final nameValues = EnumValues({
  "level_1": Name.LEVEL_1,
  "level_2": Name.LEVEL_2,
  "niveau 4": Name.NIVEAU_4
});

class Profile {
  int? id;
  int? userId;
  String? lastName;
  String? firstName;
  String? image;
  DateTime? birthDate;
  Sex? sex;
  HabitationType? habitationType;
  String? number;
  String? stage;
  String? box;
  dynamic country;
  int? zipCodeId;
  Address? address;
  String? cin;
  String? selfie;
  String? cinRecto;
  String? cinVerso;
  String? iban;
  String? bic;
  dynamic mrz;
  int? score;
  int? level;
  Preferences? preferences;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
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

  factory Profile.fromJson(Map<String, dynamic> json) {
    //print("JSON data for Profile: //////////// $json");
    final profileData = json['account']['profile'];
    return Profile(
      id: profileData['id'],
      userId: profileData['user_id'],
      lastName: profileData['last_name'],
      firstName: profileData['first_name'],
      image: profileData["image"],
      birthDate: profileData["birth_date"] == null
          ? null
          : DateTime.parse(profileData["birth_date"]),
      sex: sexValues.map[profileData["sex"]],
      habitationType: habitationTypeValues.map[profileData["habitation_type"]],
      number: profileData["number"],
      stage: profileData["stage"],
      box: profileData["box"],
      country: profileData["country"],
      zipCodeId: profileData["zip_code_id"],
      address: addressValues.map[profileData["address"]],
      cin: profileData["cin"],
      selfie: profileData["selfie"],
      cinRecto: profileData["cin_recto"],
      cinVerso: profileData["cin_verso"],
      iban: profileData["iban"],
      bic: profileData["bic"],
      mrz: profileData["mrz"],
      score: profileData["score"],
      level: profileData["level"],
      preferences: profileData["preferences"] == null
          ? null
          : Preferences.fromJson(profileData["preferences"]),
      deletedAt: profileData["deleted_at"],
      createdAt: profileData["created_at"] == null
          ? null
          : DateTime.parse(profileData["created_at"]),
      updatedAt: profileData["updated_at"] == null
          ? null
          : DateTime.parse(profileData["updated_at"]),
      mobileOnBoardingStep: profileData["mobile_on_boarding_step"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "last_name": lastName,
        "first_name": firstName,
        "image": image,
        "birth_date":
            "${birthDate!.year.toString().padLeft(4, '0')}-${birthDate!.month.toString().padLeft(2, '0')}-${birthDate!.day.toString().padLeft(2, '0')}",
        "sex": sexValues.reverse[sex],
        "habitation_type": habitationTypeValues.reverse[habitationType],
        "number": number,
        "stage": stage,
        "box": box,
        "country": country,
        "zip_code_id": zipCodeId,
        "address": addressValues.reverse[address],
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

enum Address { ADESSE_TEST, ADRESSE_TEST, TEST, TEST_ADRESSE }

final addressValues = EnumValues({
  "Adesse test": Address.ADESSE_TEST,
  "adresse test": Address.ADRESSE_TEST,
  "test": Address.TEST,
  "test adresse": Address.TEST_ADRESSE
});

enum HabitationType { INDIVIDUAL }

final habitationTypeValues =
    EnumValues({"individual": HabitationType.INDIVIDUAL});

class Preferences {
  Language? language;

  Preferences({
    this.language,
  });

  factory Preferences.fromJson(Map<String, dynamic> json) => Preferences(
        language: languageValues.map[json["language"]],
      );

  Map<String, dynamic> toJson() => {
        "language": languageValues.reverse[language],
      };
}

enum Language { FR, NL }

final languageValues = EnumValues({"fr": Language.FR, "nl": Language.NL});

enum Sex { FEMALE, MALE }

final sexValues = EnumValues({"female": Sex.FEMALE, "male": Sex.MALE});

enum StarterSurvey { FINISHED, STARTED }

final starterSurveyValues = EnumValues(
    {"finished": StarterSurvey.FINISHED, "started": StarterSurvey.STARTED});

enum UserType { BACK_OFFICE, LEAD, SELF_SIGNUP }

final userTypeValues = EnumValues({
  "back_office": UserType.BACK_OFFICE,
  "lead": UserType.LEAD,
  "self_signup": UserType.SELF_SIGNUP
});

enum InvitationStatus { ACCEPTED, PENDING, REJECTED }

final invitationStatusValues = EnumValues({
  "accepted": InvitationStatus.ACCEPTED,
  "pending": InvitationStatus.PENDING,
  "rejected": InvitationStatus.REJECTED
});

enum LeadStatus { IN_PROGRESS, NEW }

final leadStatusValues =
    EnumValues({"in_progress": LeadStatus.IN_PROGRESS, "new": LeadStatus.NEW});

class Sponsor {
  int? id;
  dynamic odooId;
  Email? email;
  String? phone;
  UserType? userType;
  dynamic uhubUserId;
  dynamic usellUserId;
  int? firstAuth;
  dynamic freeMembershipMicroPartnerUpdatedAt;
  dynamic freeMembershipMicroPartnerId;
  DateTime? emailVerifiedAt;
  DateTime? phoneVerifiedAt;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  StarterSurvey? starterSurvey;
  Profile? profile;
  Level? level;

  Sponsor({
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
  });

  factory Sponsor.fromJson(Map<String, dynamic> json) => Sponsor(
        id: json["id"],
        odooId: json["odoo_id"],
        email: emailValues.map[json["email"]],
        phone: json["phone"],
        userType: userTypeValues.map[json["user_type"]],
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
        starterSurvey: starterSurveyValues.map[json["starter_survey"]],
        profile:
            json["profile"] == null ? null : Profile.fromJson(json["profile"]),
        level: json["level"] == null ? null : Level.fromJson(json["level"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "odoo_id": odooId,
        "email": emailValues.reverse[email],
        "phone": phone,
        "user_type": userTypeValues.reverse[userType],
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
        "starter_survey": starterSurveyValues.reverse[starterSurvey],
        "profile": profile?.toJson(),
        "level": level?.toJson(),
      };
}

enum Email { JINENEHEDFI9_GMAIL_COM }

final emailValues =
    EnumValues({"jinenehedfi9@gmail.com": Email.JINENEHEDFI9_GMAIL_COM});

class Link {
  String? url;
  String? label;
  bool? active;

  Link({
    this.url,
    this.label,
    this.active,
  });

  factory Link.fromJson(Map<String, dynamic> json) => Link(
        url: json["url"],
        label: json["label"],
        active: json["active"],
      );

  Map<String, dynamic> toJson() => {
        "url": url,
        "label": label,
        "active": active,
      };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
