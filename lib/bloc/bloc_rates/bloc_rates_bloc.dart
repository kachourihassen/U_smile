import 'package:bloc/bloc.dart';
import 'package:usmile/bloc/bloc_rates/bloc_rates_event.dart';
import 'package:usmile/bloc/bloc_rates/bloc_rates_state.dart';
import 'package:usmile/bloc/bloc_rates/repo_rates.dart';

class BlocRatesBloc extends Bloc<BlocRatesEvent, BlocRatesState> {
  CurrencyExchangeHistoryApiService _currencyExchangeHistoryApiService;
  BlocRatesBloc(this._currencyExchangeHistoryApiService)
      : super(InRatesState()) {
    on<DoRatesEvent>((event, emit) async {
      final result =
          await _currencyExchangeHistoryApiService.getCurrencyExchangeHistory();

      emit(LoadingRatesState());
      if (result != "") {
        emit(SuccRatesState(rates: result));
      } else {
        emit(ErrorRatesState("Error: Empty result from the API"));
      }
    });
  }
}
