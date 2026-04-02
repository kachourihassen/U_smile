// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:usmile/models/rate_model.dart';

abstract class BlocRatesState extends Equatable {}

/// Loading
class LoadingRatesState extends BlocRatesState {
  @override
  List<Object> get props => [];
}

/// Initialized
class InRatesState extends BlocRatesState {
  @override
  List<Object> get props => [];
}

/// Error
class ErrorRatesState extends BlocRatesState {
  final String? msgError;
  ErrorRatesState(this.msgError);
  @override
  List<Object?> get props => [msgError];
}

/// UserSucc
class SuccRatesState extends BlocRatesState {
  late CurrencyExchangeHistoryModel rates;
  SuccRatesState({required this.rates});
  @override
  List<Object?> get props => [rates];
}
