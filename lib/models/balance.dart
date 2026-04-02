import 'dart:convert';

Balance balanceFromJson(String str) => Balance.fromJson(json.decode(str));

String balanceToJson(Balance data) => json.encode(data.toJson());

class Balance {
    int? pendingBalance;
    int? activeBalance;

    Balance({
        this.pendingBalance,
        this.activeBalance,
    });

    factory Balance.fromJson(Map<String, dynamic> json) => Balance(
        pendingBalance: json["pending_balance"],
        activeBalance: json["active_balance"],
    );

    Map<String, dynamic> toJson() => {
        "pending_balance": pendingBalance,
        "active_balance": activeBalance,
    };
}