import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
abstract class BlocProductsEvent extends Equatable {}
///// Product List /////
class DogetProductEvent extends BlocProductsEvent {
  @override
  List<Object?> get props => [];
}

///// Valid Product /////
class DoProductValidEvent extends BlocProductsEvent {
  final int? productId;
  DoProductValidEvent({
    this.productId,
  });
  @override
  List<Object?> get props => [
        productId,
      ];
}
