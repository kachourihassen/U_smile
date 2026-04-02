
import 'dart:convert';

Map<String, List<CurrencyExchangeHistoryModel>> currencyExchangeHistoryModelFromJson(String str) => Map.from(json.decode(str)).map((k, v) => MapEntry<String, List<CurrencyExchangeHistoryModel>>(k, List<CurrencyExchangeHistoryModel>.from(v.map((x) => CurrencyExchangeHistoryModel.fromJson(x)))));

String currencyExchangeHistoryModelToJson(Map<String, List<CurrencyExchangeHistoryModel>> data) => json.encode(Map.from(data).map((k, v) => MapEntry<String, dynamic>(k, List<dynamic>.from(v.map((x) => x.toJson())))));

class CurrencyExchangeHistoryModel {
    final int? id;
    final int? uCoins;
    final int? devise;
    final int? currencyId;
    final dynamic deletedAt;
    final DateTime? createdAt;
    final DateTime? updatedAt;
    final Currency? currency;

    CurrencyExchangeHistoryModel({
        this.id,
        this.uCoins,
        this.devise,
        this.currencyId,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
        this.currency,
    });

    factory CurrencyExchangeHistoryModel.fromJson(Map<String, dynamic> json) => CurrencyExchangeHistoryModel(
        id: json["id"],
        uCoins: json["u_coins"],
        devise: json["devise"],
        currencyId: json["currency_id"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        currency: json["currency"] == null ? null : Currency.fromJson(json["currency"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "u_coins": uCoins,
        "devise": devise,
        "currency_id": currencyId,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "currency": currency?.toJson(),
    };
}

class Currency {
    final int? id;
    final String? currencyName;
    final String? status;
    final dynamic deletedAt;
    final DateTime? createdAt;
    final DateTime? updatedAt;

    Currency({
        this.id,
        this.currencyName,
        this.status,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
    });

    factory Currency.fromJson(Map<String, dynamic> json) => Currency(
        id: json["id"],
        currencyName: json["currency_name"],
        status: json["status"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "currency_name": currencyName,
        "status": status,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
