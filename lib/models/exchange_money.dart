class MoneyExchange {
  String? message;
  Balance? balance;
  Transaction? transaction;

  MoneyExchange({this.message, this.balance, this.transaction});

  MoneyExchange.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    balance =
        json['balance'] != null ? new Balance.fromJson(json['balance']) : null;
    transaction = json['transaction'] != null
        ? new Transaction.fromJson(json['transaction'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.balance != null) {
      data['balance'] = this.balance!.toJson();
    }
    if (this.transaction != null) {
      data['transaction'] = this.transaction!.toJson();
    }
    return data;
  }
}

class Balance {
  int? id;
  int? userId;
  int? activeBalance;
  int? pendingBalance;
  String? createdAt;
  String? updatedAt;

  Balance(
      {this.id,
      this.userId,
      this.activeBalance,
      this.pendingBalance,
      this.createdAt,
      this.updatedAt});

  Balance.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    activeBalance = json['active_balance'];
    pendingBalance = json['pending_balance'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['active_balance'] = this.activeBalance;
    data['pending_balance'] = this.pendingBalance;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Transaction {
  int? id;
  int? ucoinsAccountId;
  String? transactionType;
  int? transactionAmount;
  String? transactionState;
  String? transactionNature;
  String? createdAt;
  String? updatedAt;
  UcoinsWireExchange? ucoinsWireExchange;

  Transaction(
      {this.id,
      this.ucoinsAccountId,
      this.transactionType,
      this.transactionAmount,
      this.transactionState,
      this.transactionNature,
      this.createdAt,
      this.updatedAt,
      this.ucoinsWireExchange});

  Transaction.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    ucoinsAccountId = json['ucoins_account_id'];
    transactionType = json['transaction_type'];
    transactionAmount = json['transaction_amount'];
    transactionState = json['transaction_state'];
    transactionNature = json['transaction_nature'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    ucoinsWireExchange = json['ucoins_wire_exchange'] != null
        ? new UcoinsWireExchange.fromJson(json['ucoins_wire_exchange'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['ucoins_account_id'] = this.ucoinsAccountId;
    data['transaction_type'] = this.transactionType;
    data['transaction_amount'] = this.transactionAmount;
    data['transaction_state'] = this.transactionState;
    data['transaction_nature'] = this.transactionNature;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.ucoinsWireExchange != null) {
      data['ucoins_wire_exchange'] = this.ucoinsWireExchange!.toJson();
    }
    return data;
  }
}

class UcoinsWireExchange {
  int? id;
  int? ucoinsAmount;
  int? ucoinsTransactionId;
  int? currencyId;
  int? currencyAmount;
  String? status;
  Null approvalUserId;
  Null approvalDate;
  Null rejectionReason;
  String? userScore;
  String? createdAt;
  String? updatedAt;

  UcoinsWireExchange(
      {this.id,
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
      this.updatedAt});

  UcoinsWireExchange.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    ucoinsAmount = json['ucoins_amount'];
    ucoinsTransactionId = json['ucoins_transaction_id'];
    currencyId = json['currency_id'];
    currencyAmount = json['currency_amount'];
    status = json['status'];
    approvalUserId = json['approval_user_id'];
    approvalDate = json['approval_date'];
    rejectionReason = json['rejection_reason'];
    userScore = json['user_score'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['ucoins_amount'] = this.ucoinsAmount;
    data['ucoins_transaction_id'] = this.ucoinsTransactionId;
    data['currency_id'] = this.currencyId;
    data['currency_amount'] = this.currencyAmount;
    data['status'] = this.status;
    data['approval_user_id'] = this.approvalUserId;
    data['approval_date'] = this.approvalDate;
    data['rejection_reason'] = this.rejectionReason;
    data['user_score'] = this.userScore;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
