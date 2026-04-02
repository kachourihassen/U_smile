class GeneralConditions {
  final int? id;
  final int? languageId;
  final String? type;
  final String? title;
  final String? body;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  GeneralConditions({
    this.id,
    this.languageId,
    this.type,
    this.title,
    this.body,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory GeneralConditions.fromJson(Map<String, dynamic> json) {
    return GeneralConditions(
      id: json['id'] as int?,
      languageId: json['language_id'] as int?,
      type: json['type'] as String?,
      title: json['title'] as String?,
      body: json['body'] as String?,
      deletedAt: json['deleted_at'],
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'language_id': languageId,
        'type': type,
        'title': title,
        'body': body,
        'deleted_at': deletedAt,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
      };
}
