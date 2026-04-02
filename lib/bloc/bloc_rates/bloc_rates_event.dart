import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
abstract class BlocRatesEvent extends Equatable {}

class DoRatesEvent extends BlocRatesEvent {
  @override
  List<Object> get props => [];
}
