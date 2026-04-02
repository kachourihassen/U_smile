// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
abstract class BlocRegGsmState extends Equatable {}

class RegGsmInitial extends BlocRegGsmState {
  @override
  List<Object?> get props => [];
}

class RegGsmSuccessful extends BlocRegGsmState {
  @override
  List<Object?> get props => [];
}

class RegGsmLoading extends BlocRegGsmState {
  @override
  List<Object?> get props => [];
}

class RegGsmError extends BlocRegGsmState {
  String? msgError;
  RegGsmError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

class RegGsmVerSuccessful extends BlocRegGsmState {
  @override
  List<Object?> get props => [];
}

class RegGsmVerError extends BlocRegGsmState {
  String? msgError;
  RegGsmVerError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

class RegGsmConfError extends BlocRegGsmState {
  String? msgError;
  RegGsmConfError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

class RegGsmSuccCodeEvent extends BlocRegGsmState {
  @override
  List<Object?> get props => [];
}

class RegGsmCreateProfError extends BlocRegGsmState {
  String? msgError;
  RegGsmCreateProfError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

class RegGsmSuccCreateProf extends BlocRegGsmState {
  @override
  List<Object?> get props => [];
}
