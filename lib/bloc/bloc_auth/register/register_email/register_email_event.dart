// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
abstract class BlocRegEmailEvent extends Equatable {}

class RegEmailEvent extends BlocRegEmailEvent {
  String? email;
  String? password;
  String? confirmpassword;

  RegEmailEvent({this.email, this.password, this.confirmpassword});

  @override
  List<Object?> get props => [email, password, confirmpassword];
}

class RegEmailVerifCodeEvent extends BlocRegEmailEvent {
  String? token;
  String? type;

  RegEmailVerifCodeEvent({this.token, this.type});

  @override
  List<Object?> get props => [token, type];
}

class RegEmailConfCodeEvent extends BlocRegEmailEvent {
  String? token;
  String? code;
  String? email;
  String? type;

  RegEmailConfCodeEvent({this.token, this.code, this.email, this.type});

  @override
  List<Object?> get props => [token, code, email, type];
}

class RegEmailSuccCreateProfEvent extends BlocRegEmailEvent {
  String? token;
  String? lastName;
  String? firstName;
  String? birthDate;
  String? sex;
  String? email;
  String? base64Image;

  RegEmailSuccCreateProfEvent({
    this.token,
    this.lastName,
    this.firstName,
    this.birthDate,
    this.sex,
    this.email,
    this.base64Image,
  });

  @override
  List<Object?> get props => [
        token,
        lastName,
        firstName,
        birthDate,
        sex,
        email,
        base64Image,
      ];
}
