// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';

abstract class ResetpasswordState extends Equatable {}

class ForgetPasswordEmailInitial extends ResetpasswordState {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordEmailSuccessful extends ResetpasswordState {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordEmailLoading extends ResetpasswordState {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordEmailError extends ResetpasswordState {
  String? msgError;
  ForgetPasswordEmailError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

//////////////////////////////////////////////
///
///
class ForgetPasswordGsmInitial extends ResetpasswordState {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordGsmSuccessful extends ResetpasswordState {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordGsmLoading extends ResetpasswordState {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordGsmError extends ResetpasswordState {
  String? msgError;
  ForgetPasswordGsmError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

//////////////////////////////////////////////
///
///
class ForgetPasswordVerifInitial extends ResetpasswordState {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordVerifSuccessful extends ResetpasswordState {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordVerifLoading extends ResetpasswordState {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordVerifError extends ResetpasswordState {
  String? msgError;
  ForgetPasswordVerifError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

//////////////////////////////////////////////
///
///
class ForgetPasswordChngInitial extends ResetpasswordState {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordChngSuccessful extends ResetpasswordState {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordChngLoading extends ResetpasswordState {
  @override
  List<Object?> get props => [];
}

class ForgetPasswordChngError extends ResetpasswordState {
  String? msgError;
  ForgetPasswordChngError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}
