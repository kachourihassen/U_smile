import 'package:bloc/bloc.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_event.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_state.dart';
import 'package:usmile/bloc/bloc_products/repo_product.dart';

// class BlocProductBloc extends Bloc<BlocProductsEvent, BlocProductsState> {
//   ActivityFieldApiService _activityFieldApiService;
//   BlocProductBloc(this._activityFieldApiService)
//       : super(InBlocProductsState()) {
//     on<DogetProductEvent>((event, emit) async {
//       emit(LoadingBlocProductsState());
//       final result = await _activityFieldApiService.fetchActivityFields();

//       if (result != "") {
//         emit(SuccessBlocProductState());
//       } else {
//         emit(ErrorBlocProductsState("Error Failed to load list of product"));
//       }
//     });
//   }
// }
class BlocProductBloc extends Bloc<BlocProductsEvent, BlocProductsState> {
  ActivityFieldApiService _activityFieldApiService;

  BlocProductBloc(this._activityFieldApiService) : super(InBlocProductsState());

  @override
  Stream<BlocProductsState> mapEventToState(BlocProductsEvent event) async* {
    if (event is DogetProductEvent) {
      yield LoadingBlocProductsState();
      try {
        final result = await _activityFieldApiService.fetchActivityFields();

        if (result.isNotEmpty) {
          yield SuccessBlocProductState(activityfields: result);
        } else {
          yield ErrorBlocProductsState("Error: Empty result from the API");
        }
      } catch (error) {
        yield ErrorBlocProductsState("Error: $error");
      }
    }
  }
}

class BlocProductValidBloc extends Bloc<BlocProductsEvent, BlocProductsState> {
  ActivityFieldApiService _activityFieldApiService;
  BlocProductValidBloc(this._activityFieldApiService)
      : super(InBlocProductValidState()) {
    on<DoProductValidEvent>((event, emit) async {
      emit(LoadingBlocProductValidState());
      final result =
          await _activityFieldApiService.debitProductExchange(event.productId);
      // var verifmessage = result.message;
      print(result);
      if (result == "ucoins.product_transaction_success") {
        emit(SuccessBlocProductValidState());
      } else {
        emit(ErrorBlocProductValidState("Failed to debit product exchange"));
      }
    });
  }
}
