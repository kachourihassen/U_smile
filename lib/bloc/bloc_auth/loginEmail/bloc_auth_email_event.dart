// ignore: depend_on_referenced_packages
// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
abstract class BlocAuthEvent extends Equatable {}

class LoginEvent extends BlocAuthEvent {
  String? email;
  String? password;

  LoginEvent({this.email, this.password});

  @override
  List<Object?> get props => [email, password];
}
