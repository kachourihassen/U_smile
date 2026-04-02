// To parse this JSON data, do
//
//     final zipCodes = zipCodesFromJson(jsonString);

import 'dart:convert';

List<ZipCodes> zipCodesFromJson(String str) => List<ZipCodes>.from(json.decode(str).map((x) => ZipCodes.fromJson(x)));

String zipCodesToJson(List<ZipCodes> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ZipCodes {
    final int? id;
    final int? zipCode;
    final String? name;
    final Region? region;
    final dynamic deletedAt;
    final dynamic createdAt;
    final dynamic updatedAt;

    ZipCodes({
        this.id,
        this.zipCode,
        this.name,
        this.region,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
    });

    factory ZipCodes.fromJson(Map<String, dynamic> json) => ZipCodes(
        id: json["id"],
        zipCode: json["zip_code"],
        name: json["name"],
        region: regionValues.map[json["region"]]!,
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "zip_code": zipCode,
        "name": name,
        "region": regionValues.reverse[region],
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
    };
}

enum Region {
    ANVERS,
    BRABANT_FLAMAND,
    BRABANT_WALLON,
    BRUXELLES,
    FLANDRE_OCCIDENTALE,
    FLANDRE_ORIENTALE,
    HAINAUT,
    LIGE,
    LIMBOURG,
    LUXEMBOURG,
    NAMUR
}

final regionValues = EnumValues({
    "Anvers": Region.ANVERS,
    "Brabant Flamand": Region.BRABANT_FLAMAND,
    "Brabant Wallon": Region.BRABANT_WALLON,
    "Bruxelles": Region.BRUXELLES,
    "Flandre-Occidentale": Region.FLANDRE_OCCIDENTALE,
    "Flandre-Orientale": Region.FLANDRE_ORIENTALE,
    "Hainaut": Region.HAINAUT,
    "Liège": Region.LIGE,
    "Limbourg": Region.LIMBOURG,
    "Luxembourg": Region.LUXEMBOURG,
    "Namur": Region.NAMUR
});

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
        reverseMap = map.map((k, v) => MapEntry(v, k));
        return reverseMap;
    }
}
