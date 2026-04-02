// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
abstract class BlocAuthState extends Equatable {}

class AuthInitial extends BlocAuthState {
  @override
  List<Object?> get props => [];
}

class AuthSuccessful extends BlocAuthState {
  @override
  List<Object?> get props => [];
}

class AuthLoading extends BlocAuthState {
  @override
  List<Object?> get props => [];
}

class AuthError extends BlocAuthState {
  String? msgError;
  AuthError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}
