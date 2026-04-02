// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';
import 'package:usmile/models/product_model.dart';

abstract class BlocProductsState extends Equatable {}

//////////////////  List of products ///////////////
/// Initialized
class InBlocProductsState extends BlocProductsState {
  @override
  List<Object> get props => [];
}

/// Loading
class LoadingBlocProductsState extends BlocProductsState {
  @override
  List<Object> get props => [];
}

/// Error
class ErrorBlocProductsState extends BlocProductsState {
  final String errorMessage;
  ErrorBlocProductsState(this.errorMessage);
  @override
  List<Object> get props => [errorMessage];
}

/// Success
class SuccessBlocProductState extends BlocProductsState {
  late List<ActivityFields>? activityfields;
  SuccessBlocProductState({this.activityfields});
  @override
  List<Object?> get props => [activityfields];
}

//////////////////  Valid  products ///////////////
////// Initialized
class InBlocProductValidState extends BlocProductsState {
  @override
  List<Object> get props => [];
}

/// Loading
class LoadingBlocProductValidState extends BlocProductsState {
  @override
  List<Object> get props => [];
}

/// Error
class ErrorBlocProductValidState extends BlocProductsState {
  final String errorMessage;
  ErrorBlocProductValidState(this.errorMessage);
  @override
  List<Object> get props => [errorMessage];
}

/// Success
class SuccessBlocProductValidState extends BlocProductsState {
  @override
  List<Object> get props => [];
}
