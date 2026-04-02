// ignore: depend_on_referenced_packages
// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
abstract class BlocAuthGsmEvent extends Equatable {}


class LoginGsmEvent extends BlocAuthGsmEvent {
  String? gsm;
  String? password;

  LoginGsmEvent({this.gsm, this.password});

  @override
  List<Object?> get props => [gsm, password];
}
