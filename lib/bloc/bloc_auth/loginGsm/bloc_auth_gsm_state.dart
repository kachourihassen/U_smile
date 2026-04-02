// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
abstract class BlocAuthGsmState extends Equatable {}

class AuthGsmInitial extends BlocAuthGsmState {
  @override
  List<Object?> get props => [];
}

class AuthGsmSuccessful extends BlocAuthGsmState {
  @override
  List<Object?> get props => [];
}

class AuthGsmLoading extends BlocAuthGsmState {
  @override
  List<Object?> get props => [];
}

class AuthGsmError extends BlocAuthGsmState {
  String? msgError;
  AuthGsmError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}
