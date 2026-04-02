
import 'dart:convert';

FaqModel faqModelFromJson(String str) => FaqModel.fromJson(json.decode(str));

String faqModelToJson(FaqModel data) => json.encode(data.toJson());

class FaqModel {
    final List<Faq>? faqs;
    final List<FaqTag>? faqTags;

    FaqModel({
        this.faqs,
        this.faqTags,
    });

    factory FaqModel.fromJson(Map<String, dynamic> json) => FaqModel(
        faqs: json["faqs"] == null ? [] : List<Faq>.from(json["faqs"]!.map((x) => Faq.fromJson(x))),
        faqTags: json["faq_tags"] == null ? [] : List<FaqTag>.from(json["faq_tags"]!.map((x) => FaqTag.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "faqs": faqs == null ? [] : List<dynamic>.from(faqs!.map((x) => x.toJson())),
        "faq_tags": faqTags == null ? [] : List<dynamic>.from(faqTags!.map((x) => x.toJson())),
    };
}

class FaqTag {
    final int? id;
    final String? name;
    final String? description;
    final int? languageId;
    final dynamic deletedAt;
    final DateTime? createdAt;
    final DateTime? updatedAt;

    FaqTag({
        this.id,
        this.name,
        this.description,
        this.languageId,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
    });

    factory FaqTag.fromJson(Map<String, dynamic> json) => FaqTag(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        languageId: json["language_id"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "language_id": languageId,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}

class Faq {
    final int? id;
    final int? userId;
    final List<int>? tags;
    final String? subject;
    final String? description;
    final int? languageId;
    final String? status;
    final dynamic publisherId;
    final DateTime? publishedAt;
    final dynamic deletedAt;
    final DateTime? createdAt;
    final DateTime? updatedAt;
    final CreatedBy? createdBy;
    final dynamic publishedBy;
    final dynamic tag;

    Faq({
        this.id,
        this.userId,
        this.tags,
        this.subject,
        this.description,
        this.languageId,
        this.status,
        this.publisherId,
        this.publishedAt,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
        this.createdBy,
        this.publishedBy,
        this.tag,
    });

    factory Faq.fromJson(Map<String, dynamic> json) => Faq(
        id: json["id"],
        userId: json["user_id"],
        tags: json["tags"] == null ? [] : List<int>.from(json["tags"]!.map((x) => x)),
        subject: json["subject"],
        description: json["description"],
        languageId: json["language_id"],
        status: json["status"],
        publisherId: json["publisher_id"],
        publishedAt: json["published_at"] == null ? null : DateTime.parse(json["published_at"]),
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        createdBy: json["created_by"] == null ? null : CreatedBy.fromJson(json["created_by"]),
        publishedBy: json["published_by"],
        tag: json["tag"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "tags": tags == null ? [] : List<dynamic>.from(tags!.map((x) => x)),
        "subject": subject,
        "description": description,
        "language_id": languageId,
        "status": status,
        "publisher_id": publisherId,
        "published_at": publishedAt?.toIso8601String(),
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "created_by": createdBy?.toJson(),
        "published_by": publishedBy,
        "tag": tag,
    };
}

class CreatedBy {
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

    CreatedBy({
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

    factory CreatedBy.fromJson(Map<String, dynamic> json) => CreatedBy(
        id: json["id"],
        odooId: json["odoo_id"],
        email: json["email"],
        phone: json["phone"],
        userType: json["user_type"],
        uhubUserId: json["uhub_user_id"],
        usellUserId: json["usell_user_id"],
        firstAuth: json["first_auth"],
        freeMembershipMicroPartnerUpdatedAt: json["free_membership_micro_partner_updated_at"],
        freeMembershipMicroPartnerId: json["free_membership_micro_partner_id"],
        emailVerifiedAt: json["email_verified_at"] == null ? null : DateTime.parse(json["email_verified_at"]),
        phoneVerifiedAt: json["phone_verified_at"] == null ? null : DateTime.parse(json["phone_verified_at"]),
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        starterSurvey: json["starter_survey"],
        profile: json["profile"] == null ? null : Profile.fromJson(json["profile"]),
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
        "free_membership_micro_partner_updated_at": freeMembershipMicroPartnerUpdatedAt,
        "free_membership_micro_partner_id": freeMembershipMicroPartnerId,
        "email_verified_at": emailVerifiedAt?.toIso8601String(),
        "phone_verified_at": phoneVerifiedAt?.toIso8601String(),
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "starter_survey": starterSurvey,
        "profile": profile?.toJson(),
        "level": level?.toJson(),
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
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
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
    final dynamic image;
    final DateTime? birthDate;
    final String? sex;
    final String? habitationType;
    final String? number;
    final String? stage;
    final String? box;
    final String? country;
    final int? zipCodeId;
    final String? address;
    final String? cin;
    final dynamic selfie;
    final dynamic cinRecto;
    final dynamic cinVerso;
    final String? iban;
    final String? bic;
    final dynamic mrz;
    final int? score;
    final int? level;
    final Preferences? preferences;
    final dynamic deletedAt;
    final DateTime? createdAt;
    final DateTime? updatedAt;
    final int? mobileOnBoardingStep;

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
        birthDate: json["birth_date"] == null ? null : DateTime.parse(json["birth_date"]),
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
        preferences: json["preferences"] == null ? null : Preferences.fromJson(json["preferences"]),
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        mobileOnBoardingStep: json["mobile_on_boarding_step"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "last_name": lastName,
        "first_name": firstName,
        "image": image,
        "birth_date": "${birthDate!.year.toString().padLeft(4, '0')}-${birthDate!.month.toString().padLeft(2, '0')}-${birthDate!.day.toString().padLeft(2, '0')}",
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
    final String? langue;

    Preferences({
        this.langue,
    });

    factory Preferences.fromJson(Map<String, dynamic> json) => Preferences(
        langue: json["langue"],
    );

    Map<String, dynamic> toJson() => {
        "langue": langue,
    };
}
