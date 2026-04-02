// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:usmile/models/balance.dart';
import 'package:usmile/models/leadlist_model.dart';
import 'package:usmile/models/status.dart';
import 'package:usmile/models/transaction_history_model.dart';

@immutable
abstract class DashbordState extends Equatable {}

///// Balance /////
class BalenceInitial extends DashbordState {
  @override
  List<Object?> get props => [];
}

class BalenceLoading extends DashbordState {
  @override
  List<Object?> get props => [];
}

class BalenceSuccess extends DashbordState {
  late List<Balance>? balance;
  BalenceSuccess({this.balance});
  List<Object?> get props => [balance];
}

class BalenceError extends DashbordState {
  String? msgError;
  BalenceError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

///// Lead List /////
class LeadInitial extends DashbordState {
  @override
  List<Object?> get props => [];
}

class LeadLoading extends DashbordState {
  @override
  List<Object?> get props => [];
}

class LeadSuccess extends DashbordState {
  late List<Profile>? profile;
  LeadSuccess({this.profile});
  List<Object?> get props => [profile];
}

class LeadError extends DashbordState {
  String? msgError;
  LeadError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

///// Transactions history /////
class DashbordInitial extends DashbordState {
  @override
  List<Object?> get props => [];
}

class DashbordLoading extends DashbordState {
  @override
  List<Object?> get props => [];
}

class DashbordSuccess extends DashbordState {
  late List<TransactionHistoryModel>? transactions;
  DashbordSuccess({this.transactions});
  List<Object?> get props => [transactions];
}

class DashbordError extends DashbordState {
  String? msgError;
  DashbordError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

///// Lead List fieulle/////
class LeadfieulleInitial extends DashbordState {
  @override
  List<Object?> get props => [];
}

class LeadfieulleLoading extends DashbordState {
  @override
  List<Object?> get props => [];
}

class LeadfieulleSuccess extends DashbordState {
  late List<Datastat>? datum;
  LeadfieulleSuccess({this.datum});
  List<Object?> get props => [datum];
}

class LeadfieulleError extends DashbordState {
  String? msgError;
  LeadfieulleError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

// ///// Cancel Transaction /////
// class CancelTransactionLoadingState extends DashbordState {
//   @override
//   List<Object?> get props => [];
// }

// class CancelTransactionSuccessState extends DashbordState {
//   @override
//   List<Object> get props => [];
// }

// class CancelTransactionErrorState extends DashbordState {
//   final String error;

//   CancelTransactionErrorState(this.error);

//   @override
//   List<Object> get props => [error];
// }
