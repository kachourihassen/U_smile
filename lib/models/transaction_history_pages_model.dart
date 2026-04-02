// To parse this JSON data, do
//
//     final transactionHistoryPagesModel = transactionHistoryPagesModelFromJson(jsonString);

import 'dart:convert';

TransactionHistoryPagesModel transactionHistoryPagesModelFromJson(String str) => TransactionHistoryPagesModel.fromJson(json.decode(str));

String transactionHistoryPagesModelToJson(TransactionHistoryPagesModel data) => json.encode(data.toJson());

class TransactionHistoryPagesModel {
    int? currentPage;
    List<Datum>? data;
    String? firstPageUrl;
    int? from;
    int? lastPage;
    String? lastPageUrl;
    List<Link>? links;
    String? nextPageUrl;
    String? path;
    int? perPage;
    String? prevPageUrl;
    int? to;
    int? total;

    TransactionHistoryPagesModel({
        this.currentPage,
        this.data,
        this.firstPageUrl,
        this.from,
        this.lastPage,
        this.lastPageUrl,
        this.links,
        this.nextPageUrl,
        this.path,
        this.perPage,
        this.prevPageUrl,
        this.to,
        this.total,
    });

    factory TransactionHistoryPagesModel.fromJson(Map<String, dynamic> json) => TransactionHistoryPagesModel(
        currentPage: json["current_page"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: json["links"] == null ? [] : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
        nextPageUrl: json["next_page_url"],
        path: json["path"],
        perPage: json["per_page"],
        prevPageUrl: json["prev_page_url"],
        to: json["to"],
        total: json["total"],
    );

    Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "first_page_url": firstPageUrl,
        "from": from,
        "last_page": lastPage,
        "last_page_url": lastPageUrl,
        "links": links == null ? [] : List<dynamic>.from(links!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
        "path": path,
        "per_page": perPage,
        "prev_page_url": prevPageUrl,
        "to": to,
        "total": total,
    };
}

class Datum {
    int? id;
    int? ucoinsAccountId;
    String? transactionType;
    int? transactionAmount;
    String? transactionState;
    String? transactionNature;
    String? createdAt;
    String? updatedAt;
    dynamic ucoinsProductExchange;
    UcoinsWireExchange? ucoinsWireExchange;

    Datum({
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

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        ucoinsAccountId: json["ucoins_account_id"],
        transactionType: json["transaction_type"],
        transactionAmount: json["transaction_amount"],
        transactionState: json["transaction_state"],
        transactionNature: json["transaction_nature"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        ucoinsProductExchange: json["ucoins_product_exchange"],
        ucoinsWireExchange: json["ucoins_wire_exchange"] == null ? null : UcoinsWireExchange.fromJson(json["ucoins_wire_exchange"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "ucoins_account_id": ucoinsAccountId,
        "transaction_type": transactionType,
        "transaction_amount": transactionAmount,
        "transaction_state": transactionState,
        "transaction_nature": transactionNature,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "ucoins_product_exchange": ucoinsProductExchange,
        "ucoins_wire_exchange": ucoinsWireExchange?.toJson(),
    };
}

class UcoinsWireExchange {
    int? id;
    int? ucoinsAmount;
    int? ucoinsTransactionId;
    int? currencyId;
    int? currencyAmount;
    String? status;
    dynamic approvalUserId;
    String? approvalDate;
    dynamic rejectionReason;
    String? userScore;
    String? createdAt;
    String? updatedAt;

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

    factory UcoinsWireExchange.fromJson(Map<String, dynamic> json) => UcoinsWireExchange(
        id: json["id"],
        ucoinsAmount: json["ucoins_amount"],
        ucoinsTransactionId: json["ucoins_transaction_id"],
        currencyId: json["currency_id"],
        currencyAmount: json["currency_amount"],
        status: json["status"],
        approvalUserId: json["approval_user_id"],
        approvalDate: json["approval_date"],
        rejectionReason: json["rejection_reason"],
        userScore: json["user_score"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "ucoins_amount": ucoinsAmount,
        "ucoins_transaction_id": ucoinsTransactionId,
        "currency_id": currencyId,
        "currency_amount": currencyAmount,
        "status": status,
        "approval_user_id": approvalUserId,
        "approval_date": approvalDate,
        "rejection_reason": rejectionReason,
        "user_score": userScore,
        "created_at": createdAt,
        "updated_at": updatedAt,
    };
}

class Link {
    String? url;
    String? label;
    bool? active;

    Link({
        this.url,
        this.label,
        this.active,
    });

    factory Link.fromJson(Map<String, dynamic> json) => Link(
        url: json["url"],
        label: json["label"],
        active: json["active"],
    );

    Map<String, dynamic> toJson() => {
        "url": url,
        "label": label,
        "active": active,
    };
}
