// To parse this JSON data, do
//
//     final transactionHistoryModel = transactionHistoryModelFromJson(jsonString);

import 'dart:convert';

List<TransactionHistoryModel> transactionHistoryModelFromJson(String str) =>
    List<TransactionHistoryModel>.from(
        json.decode(str).map((x) => TransactionHistoryModel.fromJson(x)));

String transactionHistoryModelToJson(List<TransactionHistoryModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class TransactionHistoryModel {
  final int? id;
  final int? ucoinsAccountId;
  final TransactionType? transactionType;
  final int? transactionAmount;
  final TransactionState? transactionState;
  final String? transactionNature;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final UcoinsProductExchange? ucoinsProductExchange;
  final UcoinsWireExchange? ucoinsWireExchange;

  TransactionHistoryModel({
    this.id,
    this.ucoinsAccountId,
    this.transactionType,
    this.transactionAmount,
    this.transactionState,
    this.transactionNature,
    this.createdAt,
    this.updatedAt,
    this.ucoinsProductExchange,
    this.ucoinsWireExchange,
  });

  factory TransactionHistoryModel.fromJson(Map<String, dynamic> json) =>
      TransactionHistoryModel(
        id: json["id"],
        ucoinsAccountId: json["ucoins_account_id"],
        transactionType: transactionTypeValues.map[json["transaction_type"]]!,
        transactionAmount: json["transaction_amount"],
        transactionState:
            transactionStateValues.map[json["transaction_state"]],
        transactionNature: json["transaction_nature"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        ucoinsProductExchange: json["ucoins_product_exchange"] == null
            ? null
            : UcoinsProductExchange.fromJson(json["ucoins_product_exchange"]),
        ucoinsWireExchange: json["ucoins_wire_exchange"] == null
            ? null
            : UcoinsWireExchange.fromJson(json["ucoins_wire_exchange"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "ucoins_account_id": ucoinsAccountId,
        "transaction_type": transactionTypeValues.reverse[transactionType],
        "transaction_amount": transactionAmount,
        "transaction_state": transactionStateValues.reverse[transactionState],
        "transaction_nature": transactionNature,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "ucoins_product_exchange": ucoinsProductExchange?.toJson(),
        "ucoins_wire_exchange": ucoinsWireExchange?.toJson(),
      };
}

enum TransactionState { ACTIVE }

final transactionStateValues = EnumValues({"active": TransactionState.ACTIVE});

enum TransactionType { CREDIT, DEBIT }

final transactionTypeValues = EnumValues(
    {"credit": TransactionType.CREDIT, "debit": TransactionType.DEBIT});

class UcoinsProductExchange {
  final int? id;
  final int? ucoinsAmount;
  final int? ucoinsTransactionId;
  final String? status;
  final int? approvalUserId;
  final DateTime? approvalDate;
  final String? rejectionReason;
  final dynamic approvalFile;
  final String? approvalCode;
  final int? productId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Product? product;

  UcoinsProductExchange({
    this.id,
    this.ucoinsAmount,
    this.ucoinsTransactionId,
    this.status,
    this.approvalUserId,
    this.approvalDate,
    this.rejectionReason,
    this.approvalFile,
    this.approvalCode,
    this.productId,
    this.createdAt,
    this.updatedAt,
    this.product,
  });

  factory UcoinsProductExchange.fromJson(Map<String, dynamic> json) =>
      UcoinsProductExchange(
        id: json["id"],
        ucoinsAmount: json["ucoins_amount"],
        ucoinsTransactionId: json["ucoins_transaction_id"],
        status: json["status"],
        approvalUserId: json["approval_user_id"],
        approvalDate: json["approval_date"] == null
            ? null
            : DateTime.parse(json["approval_date"]),
        rejectionReason: json["rejection_reason"],
        approvalFile: json["approval_file"],
        approvalCode: json["approval_code"],
        productId: json["product_id"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "ucoins_amount": ucoinsAmount,
        "ucoins_transaction_id": ucoinsTransactionId,
        "status": status,
        "approval_user_id": approvalUserId,
        "approval_date": approvalDate?.toIso8601String(),
        "rejection_reason": rejectionReason,
        "approval_file": approvalFile,
        "approval_code": approvalCode,
        "product_id": productId,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "product": product?.toJson(),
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
  final dynamic translation;
  final Partner? partner;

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
    this.partner,
  });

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
        translation: json["translation"],
        partner:
            json["partner"] == null ? null : Partner.fromJson(json["partner"]),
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
        "translation": translation,
        "partner": partner?.toJson(),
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
  final ActivityField? activityField;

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
    this.activityField,
  });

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
        activityField: json["activity_field"] == null
            ? null
            : ActivityField.fromJson(json["activity_field"]),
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
        "activity_field": activityField?.toJson(),
      };
}

class ActivityField {
  final int? id;
  final String? name;
  final String? description;
  final String? icon;
  final int? forMicroPartner;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final dynamic translation;

  ActivityField({
    this.id,
    this.name,
    this.description,
    this.icon,
    this.forMicroPartner,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.translation,
  });

  factory ActivityField.fromJson(Map<String, dynamic> json) => ActivityField(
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
        translation: json["translation"],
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
        "translation": translation,
      };
}

class UcoinsWireExchange {
  final int? id;
  final int? ucoinsAmount;
  final int? ucoinsTransactionId;
  final int? currencyId;
  final int? currencyAmount;
  final String? status;
  final dynamic approvalUserId;
  final DateTime? approvalDate;
  final dynamic rejectionReason;
  final String? userScore;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  UcoinsWireExchange({
    this.id,
    this.ucoinsAmount,
    this.ucoinsTransactionId,
    this.currencyId,
    this.currencyAmount,
    this.status,
    this.approvalUserId,
    this.approvalDate,
    this.rejectionReason,
    this.userScore,
    this.createdAt,
    this.updatedAt,
  });

  factory UcoinsWireExchange.fromJson(Map<String, dynamic> json) =>
      UcoinsWireExchange(
        id: json["id"],
        ucoinsAmount: json["ucoins_amount"],
        ucoinsTransactionId: json["ucoins_transaction_id"],
        currencyId: json["currency_id"],
        currencyAmount: json["currency_amount"],
        status: json["status"],
        approvalUserId: json["approval_user_id"],
        approvalDate: json["approval_date"] == null
            ? null
            : DateTime.parse(json["approval_date"]),
        rejectionReason: json["rejection_reason"],
        userScore: json["user_score"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "ucoins_amount": ucoinsAmount,
        "ucoins_transaction_id": ucoinsTransactionId,
        "currency_id": currencyId,
        "currency_amount": currencyAmount,
        "status": status,
        "approval_user_id": approvalUserId,
        "approval_date": approvalDate?.toIso8601String(),
        "rejection_reason": rejectionReason,
        "user_score": userScore,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
