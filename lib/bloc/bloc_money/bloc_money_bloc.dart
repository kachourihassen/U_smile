import 'package:bloc/bloc.dart';
import 'package:usmile/bloc/bloc_money/bloc_money_event.dart';
import 'package:usmile/bloc/bloc_money/bloc_money_state.dart';
import 'package:usmile/bloc/bloc_money/repo_money.dart';

class BlocMoneyBloc extends Bloc<BlocMoneyEvent, BlocMoneyState> {
  final UcoinsExchangeApiService _ucoinsExchangeApiService;
  BlocMoneyBloc(this._ucoinsExchangeApiService) : super(InBlocMoneyState()) {
    on<DoBlocMoneyEvent>((event, emit) async {
      emit(LoadingBlocMoneyState());
      final result = await _ucoinsExchangeApiService
          .performWireExchange(event.transactionAmount);

      var verifmessage = result.message;
      if (verifmessage == "ucoins.wire_transaction_success") {
        emit(SuccessBlocMoneyState());
      } else {
        emit(ErrorBlocMoneyState(
            "Votre Balance en UCoins n'est pas suffisante"));
      }
    });
  }
}
