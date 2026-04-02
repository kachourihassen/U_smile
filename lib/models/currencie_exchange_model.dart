class Currencie {
  int? id;
  int? uCoins;
  int? devise;
  int? currencyId;
  Null deletedAt;
  String? createdAt;
  String? updatedAt;
  Currency? currency;

  Currencie(
      {this.id,
      this.uCoins,
      this.devise,
      this.currencyId,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.currency});

  Currencie.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uCoins = json['u_coins'];
    devise = json['devise'];
    currencyId = json['currency_id'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    currency = json['currency'] != null
        ? new Currency.fromJson(json['currency'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['u_coins'] = this.uCoins;
    data['devise'] = this.devise;
    data['currency_id'] = this.currencyId;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.currency != null) {
      data['currency'] = this.currency!.toJson();
    }
    return data;
  }
}

class Currency {
  int? id;
  String? currencyName;
  String? status;
  Null deletedAt;
  String? createdAt;
  String? updatedAt;

  Currency(
      {this.id,
      this.currencyName,
      this.status,
      this.deletedAt,
      this.createdAt,
      this.updatedAt});

  Currency.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    currencyName = json['currency_name'];
    status = json['status'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['currency_name'] = this.currencyName;
    data['status'] = this.status;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
