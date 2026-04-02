// To parse this JSON data, do
//
//     final privacyPolicy = privacyPolicyFromJson(jsonString);

import 'dart:convert';

PrivacyPolicy privacyPolicyFromJson(String str) => PrivacyPolicy.fromJson(json.decode(str));

String privacyPolicyToJson(PrivacyPolicy data) => json.encode(data.toJson());

class PrivacyPolicy {
    final int? id;
    final int? languageId;
    final String? type;
    final String? title;
    final String? body;
    final dynamic deletedAt;
    final DateTime? createdAt;
    final DateTime? updatedAt;

    PrivacyPolicy({
        this.id,
        this.languageId,
        this.type,
        this.title,
        this.body,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
    });

    factory PrivacyPolicy.fromJson(Map<String, dynamic> json) => PrivacyPolicy(
        id: json["id"],
        languageId: json["language_id"],
        type: json["type"],
        title: json["title"],
        body: json["body"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "language_id": languageId,
        "type": type,
        "title": title,
        "body": body,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
