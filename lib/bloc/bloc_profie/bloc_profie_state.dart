// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
abstract class BlocProfileState extends Equatable {}

class ProfileInitial extends BlocProfileState {
  @override
  List<Object?> get props => [];
}

class ProfileSuccessful extends BlocProfileState {
  @override
  List<Object?> get props => [];
}

class ProfileLoading extends BlocProfileState {
  @override
  List<Object?> get props => [];
}

class ProfileError extends BlocProfileState {
  String? msgError;
  ProfileError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

///////////////////// Adress
///
class ProfileadressInitial extends BlocProfileState {
  @override
  List<Object?> get props => [];
}

class ProfileadressSuccessful extends BlocProfileState {
  @override
  List<Object?> get props => [];
}

class ProfileadressLoading extends BlocProfileState {
  @override
  List<Object?> get props => [];
}

class ProfileadressError extends BlocProfileState {
  String? msgError;
  ProfileadressError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

///////////////////// iban & bic
///
class ProfileibanbicInitial extends BlocProfileState {
  @override
  List<Object?> get props => [];
}

class ProfileibanbicSuccessful extends BlocProfileState {
  @override
  List<Object?> get props => [];
}

class ProfileibanbicLoading extends BlocProfileState {
  @override
  List<Object?> get props => [];
}

class ProfileibanbicError extends BlocProfileState {
  String? msgError;
  ProfileibanbicError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

///////////////////// CIN
///
class ProfilecinInitial extends BlocProfileState {
  @override
  List<Object?> get props => [];
}

class ProfilecinSuccessful extends BlocProfileState {
  @override
  List<Object?> get props => [];
}

class ProfilecinLoading extends BlocProfileState {
  @override
  List<Object?> get props => [];
}

class ProfilecinError extends BlocProfileState {
  String? msgError;
  ProfilecinError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}
