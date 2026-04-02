import 'dart:convert';

List<ContractsList> contractsListFromJson(String str) =>
    List<ContractsList>.from(
        json.decode(str).map((x) => ContractsList.fromJson(x)));

String contractsListToJson(List<ContractsList> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ContractsList {
  final String? partner;
  final int? number;
  final String? status;
  final DateTime? signatureDate;
  final dynamic installationDate;
  final List<String>? pdf;

  ContractsList({
    this.partner,
    this.number,
    this.status,
    this.signatureDate,
    this.installationDate,
    this.pdf,
  });

  factory ContractsList.fromJson(Map<String, dynamic> json) => ContractsList(
        partner: json["partner"],
        number: json["number"],
        status: json["status"],
        signatureDate: json["signature_date"] == null
            ? null
            : DateTime.parse(json["signature_date"]),
        installationDate: json["installation_date"],
        pdf: json["pdf"] == null
            ? []
            : List<String>.from(json["pdf"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "partner": partner,
        "number": number,
        "status": status,
        "signature_date": signatureDate?.toIso8601String(),
        "installation_date": installationDate,
        "pdf": pdf == null ? [] : List<dynamic>.from(pdf!.map((x) => x)),
      };
}
