part of 'dashbord_bloc.dart';

abstract class DashbordEvent extends Equatable {}

///// Balance /////
class DoBalencedashEvent extends DashbordEvent {
  @override
  List<Object?> get props => [];
}

class UpdateBalanceFromNotificationEvent extends DashbordEvent {
  final Balance balance;

  UpdateBalanceFromNotificationEvent(this.balance);

  @override
  List<Object?> get props => [balance];
}
class UpdateTransactionHistoryFromNotificationEvent extends DashbordEvent {
  final TransactionHistoryModel transactionHistoryModel;

  UpdateTransactionHistoryFromNotificationEvent(this.transactionHistoryModel);

  @override
  List<Object?> get props => [transactionHistoryModel];
}


///// Lead List /////
class DoLeaddashEvent extends DashbordEvent {
  @override
  List<Object?> get props => [];
}

///// Transactions history /////
class DoFetchdashEvent extends DashbordEvent {
  @override
  List<Object?> get props => [];
}

///// Lead List /////
class DoLeadfieulleEvent extends DashbordEvent {
  @override
  List<Object?> get props => [];
}

class DoFetchdashpageEvent extends DashbordEvent {
  @override
  List<Object?> get props => [];
}
///// Cancel Transaction /////
// class DoCancelTransactionEvent extends DashbordEvent {
//   final String transactionId;

//   DoCancelTransactionEvent(this.transactionId);

//   @override
//   List<Object> get props => [transactionId];
// }
