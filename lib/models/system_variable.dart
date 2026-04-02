import 'dart:convert';

SystemVariable systemVariableFromJson(String str) =>
    SystemVariable.fromJson(json.decode(str));

String systemVariableToJson(SystemVariable data) => json.encode(data.toJson());

class SystemVariable {
  final int? id;
  final int? maxUcoinsVirOperation;
  final int? maxUcoinsVirPerYear;
  final int? minUcoinsTransfer;
  final dynamic createdAt;
  final DateTime? updatedAt;
  final String? ucarePhoneNumber;
  final String? ucareEmail;

  SystemVariable({
    this.id,
    this.maxUcoinsVirOperation,
    this.maxUcoinsVirPerYear,
    this.minUcoinsTransfer,
    this.createdAt,
    this.updatedAt,
    this.ucarePhoneNumber,
    this.ucareEmail,
  });

  factory SystemVariable.fromJson(Map<String, dynamic> json) => SystemVariable(
        id: json["id"],
        maxUcoinsVirOperation: json["Max_ucoins_vir_operation"],
        maxUcoinsVirPerYear: json["Max_ucoins_vir_per_year"],
        minUcoinsTransfer: json["Min_ucoins_transfer"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        ucarePhoneNumber: json["ucare_phone_number"],
        ucareEmail: json["ucare_email"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "Max_ucoins_vir_operation": maxUcoinsVirOperation,
        "Max_ucoins_vir_per_year": maxUcoinsVirPerYear,
        "Min_ucoins_transfer": minUcoinsTransfer,
        "created_at": createdAt,
        "updated_at": updatedAt?.toIso8601String(),
        "ucare_phone_number": ucarePhoneNumber,
        "ucare_email": ucareEmail,
      };
}
