import 'dart:convert';

class ActivityFields {
  final int? id;
  final String? name;
  final String? description;
  final String? icon;
  final int? forMicroPartner;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Translation? translation;
  final List<Partner>? partners;

  ActivityFields({
    this.id,
    this.name,
    this.description,
    this.icon,
    this.forMicroPartner,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.translation,
    this.partners,
  });

  factory ActivityFields.fromRawJson(String str) =>
      ActivityFields.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ActivityFields.fromJson(Map<String, dynamic> json) => ActivityFields(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        icon: json["icon"],
        forMicroPartner: json["for_micro_partner"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        translation: json["translation"] == null
            ? Translation() // Provide a default instance
            : Translation.fromJson(json["translation"]),
        partners: json["partners"] == null
            ? []
            : List<Partner>.from(
                json["partners"]!.map((x) => Partner.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "icon": icon,
        "for_micro_partner": forMicroPartner,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "translation": translation?.toJson() ?? {}, // Provide a default value
        "partners": partners == null
            ? []
            : List<dynamic>.from(partners!.map((x) => x.toJson())),
      };
}

class Partner {
  final int? id;
  final String? image;
  final String? partnerName;
  final String? description;
  final int? activityFieldId;
  final int? currencyId;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<Product>? products;

  Partner({
    this.id,
    this.image,
    this.partnerName,
    this.description,
    this.activityFieldId,
    this.currencyId,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.products,
  });

  factory Partner.fromRawJson(String str) => Partner.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Partner.fromJson(Map<String, dynamic> json) => Partner(
        id: json["id"],
        image: json["image"],
        partnerName: json["partner_name"],
        description: json["description"],
        activityFieldId: json["activity_field_id"],
        currencyId: json["currency_id"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        products: json["products"] == null
            ? []
            : List<Product>.from(
                json["products"]!.map((x) => Product.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "image": image,
        "partner_name": partnerName,
        "description": description,
        "activity_field_id": activityFieldId,
        "currency_id": currencyId,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "products": products == null
            ? []
            : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class Product {
  final int? id;
  final String? image;
  final String? name;
  final String? description;
  final int? value;
  final String? validation;
  final String? visibility;
  final int? partnerId;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Translation? translation;

  Product({
    this.id,
    this.image,
    this.name,
    this.description,
    this.value,
    this.validation,
    this.visibility,
    this.partnerId,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.translation,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        image: json["image"],
        name: json["name"],
        description: json["description"],
        value: json["value"],
        validation: json["validation"],
        visibility: json["visibility"],
        partnerId: json["partner_id"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        translation: json["translation"] == null
            ? Translation() // Provide a default instance
            : Translation.fromJson(json["translation"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "image": image,
        "name": name,
        "description": description,
        "value": value,
        "validation": validation,
        "visibility": visibility,
        "partner_id": partnerId,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "translation": translation?.toJson() ?? {}, // Provide a default value
      };
}

class Translation {
  final int? id;
  final Data? data;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Translation({
    this.id,
    this.data,
    this.createdAt,
    this.updatedAt,
  });

  factory Translation.fromRawJson(String str) =>
      Translation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Translation.fromJson(Map<String, dynamic> json) => Translation(
        id: json["id"],
        data: json["data"] == null
            ? Data() // Provide a default instance
            : Data.fromJson(json["data"]),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "data": data?.toJson() ?? {}, // Provide a default value
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class Data {
  final List<Description>? name;
  final List<Description>? description;

  Data({
    this.name,
    this.description,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
  final CodeLangue? codeLangue;
  final int? languageId;

  Description({
    this.value,
    this.codeLangue,
    this.languageId,
  });

  factory Description.fromRawJson(String str) =>
      Description.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Description.fromJson(Map<String, dynamic> json) => Description(
        value: json["value"],
        codeLangue: json["code_langue"] == null
            ? null
            : codeLangueValues.map[json["code_langue"]]!,
        languageId: json["language_id"],
      );

  Map<String, dynamic> toJson() => {
        "value": value,
        "code_langue": codeLangue?.toString() ?? "", // Provide a default value
        "language_id": languageId,
      };
}

enum CodeLangue { EN, FR, NL }

final codeLangueValues =
    EnumValues({"en": CodeLangue.EN, "fr": CodeLangue.FR, "nl": CodeLangue.NL});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
