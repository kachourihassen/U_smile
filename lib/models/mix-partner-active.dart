import 'dart:convert';

List<MixPartner> temperaturesFromJson(String str) =>
    List<MixPartner>.from(json.decode(str).map((x) => MixPartner.fromJson(x)));

String mixpartner(List<MixPartner> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class MixPartner {
  int? id;
  String? name;
  String? url;
  String? icon;
  String? label;
  String? interestedIn;
  int? sponsorReward;
  int? isActive;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  Translation? translation;

  MixPartner({
    this.id,
    this.name,
    this.url,
    this.icon,
    this.label,
    this.interestedIn,
    this.sponsorReward,
    this.isActive,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.translation,
  });

  factory MixPartner.fromJson(Map<String, dynamic> json) => MixPartner(
        id: json["id"],
        name: json["name"],
        url: json["url"],
        icon: json["icon"],
        label: json["label"],
        interestedIn: json["interested_in"],
        sponsorReward: json["sponsor_reward"],
        isActive: json["is_active"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        translation: json["translation"] == null
            ? null
            : Translation.fromJson(json["translation"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "url": url,
        "icon": icon,
        "label": label,
        "interested_in": interestedIn,
        "sponsor_reward": sponsorReward,
        "is_active": isActive,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "translation": translation?.toJson(),
      };
}

class Translation {
  int? id;
  Data? data;
  DateTime? createdAt;
  DateTime? updatedAt;

  Translation({
    this.id,
    this.data,
    this.createdAt,
    this.updatedAt,
  });

  factory Translation.fromJson(Map<String, dynamic> json) => Translation(
        id: json["id"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "data": data?.toJson(),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class Data {
  List<Name>? name;

  Data({
    this.name,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        name: json["name"] == null
            ? []
            : List<Name>.from(json["name"]!.map((x) => Name.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name == null
            ? []
            : List<dynamic>.from(name!.map((x) => x.toJson())),
      };
}

class Name {
  String? value;
  String? codeLangue;
  int? languageId;

  Name({
    this.value,
    this.codeLangue,
    this.languageId,
  });

  factory Name.fromJson(Map<String, dynamic> json) => Name(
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
