import 'package:equatable/equatable.dart';

abstract class BlocMoneyState extends Equatable {}

/// Initialized
class InBlocMoneyState extends BlocMoneyState {
  @override
  List<Object> get props => [];
}

/// Loading
class LoadingBlocMoneyState extends BlocMoneyState {
  @override
  List<Object?> get props => throw UnimplementedError();
}

/// Error
class ErrorBlocMoneyState extends BlocMoneyState {
  final String errorMessage;
  ErrorBlocMoneyState(this.errorMessage);
  @override
  List<Object> get props => [errorMessage];
}

/// Success
class SuccessBlocMoneyState extends BlocMoneyState {
  @override
  List<Object> get props => [];
}
