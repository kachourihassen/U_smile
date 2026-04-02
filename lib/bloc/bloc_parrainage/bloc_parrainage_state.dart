import 'package:equatable/equatable.dart';
import 'package:usmile/models/mix-partner-active.dart';

abstract class BlocParrainageState extends Equatable {}

/// Initialized
class InBlocParrainageState extends BlocParrainageState {
  @override
  List<Object> get props => [];
}

/// Loading
class BlocParrainageLoading extends BlocParrainageState {
  @override
  List<Object?> get props => [];
}

/// Error
class ErrorBlocParrainageState extends BlocParrainageState {
  final String? errorMessage;
  ErrorBlocParrainageState(this.errorMessage);
  @override
  List<Object?> get props => [errorMessage];
}

/// Successful
class BlocParrainageSuccessful extends BlocParrainageState {
  @override
  List<Object?> get props => [];
}

/////// Mix Partner ///////

class MixPartnerInitial extends BlocParrainageState {
  @override
  List<Object?> get props => [];
}

class MixPartnerLoading extends BlocParrainageState {
  @override
  List<Object?> get props => [];
}

class MixPartnerSuccess extends BlocParrainageState {
  final List<MixPartner>? mixpartner;
  MixPartnerSuccess({this.mixpartner});
  List<Object?> get props => [mixpartner];
}

class MixPartnerError extends BlocParrainageState {
  final String? msgError;
  MixPartnerError(this.msgError);
  @override
  List<Object?> get props => [msgError];
}
