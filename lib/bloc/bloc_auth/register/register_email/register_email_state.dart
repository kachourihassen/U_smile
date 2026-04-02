// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
abstract class BlocRegEmailState extends Equatable {}

class RegEmailInitial extends BlocRegEmailState {
  @override
  List<Object?> get props => [];
}

class RegEmailSuccessful extends BlocRegEmailState {
  @override
  List<Object?> get props => [];
}

class RegEmailLoading extends BlocRegEmailState {
  @override
  List<Object?> get props => [];
}

class RegEmailError extends BlocRegEmailState {
  String? msgError;
  RegEmailError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

class RegEmailVerSuccessful extends BlocRegEmailState {
  @override
  List<Object?> get props => [];
}

class RegEmailVerError extends BlocRegEmailState {
  String? msgError;
  RegEmailVerError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

class RegEmailSuccCode extends BlocRegEmailState {
  @override
  List<Object?> get props => [];
}

class RegEmailConfError extends BlocRegEmailState {
  String? msgError;
  RegEmailConfError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

class RegEmailSuccCreateProf extends BlocRegEmailState {
  @override
  List<Object?> get props => [];
}

class RegEmailCreateProfError extends BlocRegEmailState {
  String? msgError;
  RegEmailCreateProfError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}
