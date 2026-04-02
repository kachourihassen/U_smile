// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
abstract class BlocResetPasswordEvent extends Equatable {}

class ForgetPasswordEmailEvent extends BlocResetPasswordEvent {
  String? email;

  ForgetPasswordEmailEvent({
    this.email,
  });

  @override
  List<Object?> get props => [email];
}

class ForgetPasswordGsmEvent extends BlocResetPasswordEvent {
  String? gsm;

  ForgetPasswordGsmEvent({
    this.gsm,
  });

  @override
  List<Object?> get props => [gsm];
}

class ForgetPasswordVerifEvent extends BlocResetPasswordEvent {
  String? code;

  ForgetPasswordVerifEvent({
    this.code,
  });

  @override
  List<Object?> get props => [code];
}

class ForgetPasswordChngEvent extends BlocResetPasswordEvent {
  String? code;
  String? password;
  String? confirmpassword;

  ForgetPasswordChngEvent({
    this.code,
    this.password,
    this.confirmpassword,
  });

  @override
  List<Object?> get props => [code, password, confirmpassword];
}
