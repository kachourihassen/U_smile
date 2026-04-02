// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
abstract class BlocRegGsmEvent extends Equatable {}

class RegGsmEvent extends BlocRegGsmEvent {
  String? gsm;
  String? password;
  String? confirmpassword;

  RegGsmEvent({this.gsm, this.password, this.confirmpassword});

  @override
  List<Object?> get props => [gsm, password, confirmpassword];
}

class RegGsmVerifCodeEvent extends BlocRegGsmEvent {
  String? token;
  String? type;

  RegGsmVerifCodeEvent({this.token, this.type});

  @override
  List<Object?> get props => [token, type];
}

class RegGsmConfCodeEvent extends BlocRegGsmEvent {
  String? token;
  String? type;
  String? gsm;
  String? code;

  RegGsmConfCodeEvent({this.token, this.type, this.gsm, this.code});

  @override
  List<Object?> get props => [token, type, gsm, code];
}

class RegGsmSuccCreateProfEvent extends BlocRegGsmEvent {
  String? token;
  String? lastName;
  String? firstName;
  String? birthDate;
  String? sex;
  String? phone;
  String? base64Image;

  RegGsmSuccCreateProfEvent({
    this.token,
    this.lastName,
    this.firstName,
    this.birthDate,
    this.sex,
    this.phone,
    this.base64Image,
  });

  @override
  List<Object?> get props => [
        token,
        lastName,
        firstName,
        birthDate,
        sex,
        phone,
        base64Image,
      ];
}
