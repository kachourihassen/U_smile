import 'dart:convert';

Appuser appuserModelFromJson(String str) => Appuser.fromJson(json.decode(str));

String appuserModelToJson(Appuser data) => json.encode(data.toJson());

class Appuser {
  final AppuserModel? appusers;

  Appuser({
    this.appusers,
  });

  factory Appuser.fromJson(Map<String, dynamic> json) => Appuser(
        appusers: json["appusers"] == null
            ? null
            : AppuserModel.fromJson(json["appusers"]),
      );

  Map<String, dynamic> toJson() => {
        "appusers": appusers?.toJson(),
      };
}

class AppuserModel {
  int? currentPage;
  List<Datum>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  dynamic nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  AppuserModel({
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

  factory AppuserModel.fromJson(Map<String, dynamic> json) => AppuserModel(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: json["links"] == null
            ? []
            : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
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
  String? odooId;
  List<int>? interestedIn;
  String? type;
  String? leadStatus;
  String? invitationToken;
  String? invitationStatus;
  int? optIn;
  String? optInAt;
  dynamic remarks;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  Account? account;
  List<Sponsor>? sponsors;

  Datum({
    this.id,
    this.userId,
    this.sponsorId,
    this.odooId,
    this.interestedIn,
    this.type,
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
            : List<int>.from(json["interested_in"]!.map((x) => x)),
        type: json["type"],
        leadStatus: json["lead_status"],
        invitationToken: json["invitation_token"],
        invitationStatus: json["invitation_status"],
        optIn: json["opt_in"],
        optInAt: json["opt_in_at"],
        remarks: json["remarks"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        account:
            json["account"] == null ? null : Account.fromJson(json["account"]),
        sponsors: json["sponsors"] == null
            ? []
            : List<Sponsor>.from(
                json["sponsors"]!.map((x) => Sponsor.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "sponsor_id": sponsorId,
        "odoo_id": odooId,
        "interested_in": interestedIn == null
            ? []
            : List<dynamic>.from(interestedIn!.map((x) => x)),
        "type": type,
        "lead_status": leadStatus,
        "invitation_token": invitationToken,
        "invitation_status": invitationStatus,
        "opt_in": optIn,
        "opt_in_at": optInAt,
        "remarks": remarks,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "account": account?.toJson(),
        "sponsors": sponsors == null
            ? []
            : List<dynamic>.from(sponsors!.map((x) => x.toJson())),
      };
}

class Account {
  int? id;
  String? email;
  String? phone;
  int? isAppInstalled;
  AccountProfile? profile;
  Level? level;

  Account({
    this.id,
    this.email,
    this.phone,
    this.isAppInstalled,
    this.profile,
    this.level,
  });

  factory Account.fromJson(Map<String, dynamic> json) => Account(
        id: json["id"],
        email: json["email"],
        phone: json["phone"],
        isAppInstalled: json["is_app_installed"],
        profile: json["profile"] == null
            ? null
            : AccountProfile.fromJson(json["profile"]),
        level: json["level"] == null ? null : Level.fromJson(json["level"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "email": email,
        "phone": phone,
        "is_app_installed": isAppInstalled,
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

class AccountProfile {
  int? id;
  int? userId;
  String? lastName;
  String? firstName;
  dynamic image;
  DateTime? birthDate;
  String? sex;
  String? habitationType;
  String? number;
  dynamic stage;
  String? box;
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

  AccountProfile({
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

  factory AccountProfile.fromJson(Map<String, dynamic> json) => AccountProfile(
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

class Sponsor {
  int? id;
  int? odooId;
  String? email;
  String? phone;
  String? userType;
  dynamic uhubUserId;
  dynamic usellUserId;
  int? firstAuth;
  dynamic freeMembershipMicroPartnerUpdatedAt;
  dynamic freeMembershipMicroPartnerId;
  String? emailVerifiedAt;
  String? phoneVerifiedAt;
  String? sponsorLink;
  String? appUserSponsorLink;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  int? optInRewarded;
  SponsorProfile? profile;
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
    this.sponsorLink,
    this.appUserSponsorLink,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.optInRewarded,
    this.profile,
    this.level,
  });

  factory Sponsor.fromJson(Map<String, dynamic> json) => Sponsor(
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
        profile: json["profile"] == null
            ? null
            : SponsorProfile.fromJson(json["profile"]),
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

class SponsorProfile {
  int? id;
  int? userId;
  String? lastName;
  String? firstName;
  String? image;
  DateTime? birthDate;
  String? sex;
  String? habitationType;
  String? number;
  dynamic stage;
  dynamic box;
  dynamic country;
  int? zipCodeId;
  String? address;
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
  String? createdAt;
  String? updatedAt;
  dynamic mobileOnBoardingStep;

  SponsorProfile({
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

  factory SponsorProfile.fromJson(Map<String, dynamic> json) => SponsorProfile(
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
