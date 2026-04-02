// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:usmile/models/user_model.dart';

abstract class UserState extends Equatable {}

/// Initialized
class InUserState extends UserState {
  @override
  List<Object> get props => [];
}

/// User loading
class UserLoadingState extends UserState {
  @override
  List<Object> get props => [];
}

/// ErrorUser
class ErrorUserState extends UserState {
  final String? msgError;
  ErrorUserState(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

/// UserSucc
class UserSuccState extends UserState {
  late User user;
  UserSuccState({required this.user});
  @override
  List<Object?> get props => [user];
}
