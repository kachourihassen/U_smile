// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
abstract class BlocProfileEvent extends Equatable {}

class DoProfileEvent extends BlocProfileEvent {
  String? lastName;
  String? firstName;
  String? birthDate;
  String? sex;

  DoProfileEvent({
    this.lastName,
    this.firstName,
    this.birthDate,
    this.sex,
  });

  @override
  List<Object?> get props => [
        lastName,
        firstName,
        birthDate,
        sex,
      ];
}

////////////////// Adress

class DoProfileadressEvent extends BlocProfileEvent {
  String? habitation_type;
  String? number;
  String? stage;
  String? box;
  int? zip_code_id;
  String? address;

  DoProfileadressEvent({
    this.habitation_type,
    this.number,
    this.stage,
    this.box,
    this.zip_code_id,
    this.address,
  });

  @override
  List<Object?> get props => [
        habitation_type,
        number,
        stage,
        box,
        zip_code_id,
        address,
      ];
}

///////////////// Iban & bic

class DoProfileibanbicEvent extends BlocProfileEvent {
  String? iban;
  String? bic;

  DoProfileibanbicEvent({
    this.iban,
    this.bic,
  });

  @override
  List<Object?> get props => [
        iban,
        bic,
      ];
}

/////////////////  CIN

class DoProfilecinEvent extends BlocProfileEvent {
  String? cinRectoImageBase64;
  String? cinVersoImageBase64;
  String? selfieImageBase64;
  String? cin;

  DoProfilecinEvent({
    this.cinRectoImageBase64,
    this.cinVersoImageBase64,
    this.selfieImageBase64,
    this.cin,
  });

  @override
  List<Object?> get props => [
        cinRectoImageBase64,
        cinVersoImageBase64,
        selfieImageBase64,
        cin,
      ];
}
