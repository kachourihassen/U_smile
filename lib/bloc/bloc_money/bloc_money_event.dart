import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
abstract class BlocMoneyEvent extends Equatable {}

class DoBlocMoneyEvent extends BlocMoneyEvent {
  final double? transactionAmount;

  DoBlocMoneyEvent({
    this.transactionAmount,
  });

  @override
  List<Object?> get props => [
        transactionAmount,
      ];
}
