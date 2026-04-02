import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_state.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/models/balance.dart';
import 'package:usmile/models/transaction_history_model.dart';

part 'dashbord_event.dart';

class BalenceDashbordBloc extends Bloc<DashbordEvent, DashbordState> {
  final DashRepo _dashRepo;
  /////// Balence ///////
  BalenceDashbordBloc(this._dashRepo) : super(BalenceInitial()) {
    on<DoBalencedashEvent>((event, emit) async {
      final result = await _dashRepo.getBalancedash();

      emit(BalenceLoading());
      if (result != "") {
        emit(BalenceSuccess(balance: result));
      } else {
        emit(BalenceError("Failed to load Balance"));
      }
    });
    // This should be outside of the DoBalencedashEvent
    on<UpdateBalanceFromNotificationEvent>((event, emit) {
      emit(BalenceSuccess(balance: [event.balance]));
    });
  }
}

class LeadDashbordBloc extends Bloc<DashbordEvent, DashbordState> {
  final DashRepo _dashRepo;
  LeadDashbordBloc(this._dashRepo) : super(LeadInitial()) {
    /////// LeadList ///////
    on<DoLeaddashEvent>((event, emit) async {
      final result = await _dashRepo.getLeadslistdash();
      emit(LeadLoading());
      if (result != "") {
        emit(LeadSuccess(profile: result));
      } else {
        emit(LeadError("Failed to load LeadList: ${result.toString()}"));
      }
    });
  }
}

class DashbordBloc extends Bloc<DashbordEvent, DashbordState> {
  final DashRepo _dashRepo;

  DashbordBloc(this._dashRepo) : super(DashbordInitial()) {
    /////// Transaction History ///////
    on<DoFetchdashEvent>((event, emit) async {
      final result = await _dashRepo.getTransactionHistory();
      emit(DashbordLoading());
      if (result != "") {
        emit(DashbordSuccess(transactions: result));
      } else {
        emit(DashbordError("Failed to load Transaction History"));
      }
    });
    // This should be outside of the DoBalencedashEvent
    on<UpdateTransactionHistoryFromNotificationEvent>((event, emit) {
      emit(DashbordSuccess(transactions: [event.transactionHistoryModel]));
    });
  }
}

// //!! dashboard bloc with the stream
// class DashbordBloc extends Bloc<DashbordEvent, DashbordState> {
//   final DashRepo _dashRepo;

//   DashbordBloc(this._dashRepo) : super(DashbordInitial());

//   @override
//   Stream<DashbordState> mapEventToState(DashbordEvent event) async* {
//     if (event is DoFetchdashEvent) {
//       try {
//         yield DashbordLoading();

//         final result = await _dashRepo.getTransactionHistory();

//         if (result != "") {
//           yield DashbordSuccess(transactions: result);
//         } else {
//           yield DashbordError("Failed to load Transaction History");
//         }
//       } catch (error) {
//         yield DashbordError("Error: $error");
//       }
//     }
//   }
// }

class LeadfieulleBloc extends Bloc<DashbordEvent, DashbordState> {
  final DashRepo _dashRepo;
  LeadfieulleBloc(this._dashRepo) : super(LeadfieulleInitial()) {
    /////// LeadListfieulle ///////
    on<DoLeadfieulleEvent>((event, emit) async {
      final result = await _dashRepo.getLeadslistfieulle();

      emit(LeadfieulleLoading());
      if (result != "") {
        emit(LeadfieulleSuccess(datum: result));
      } else {
        emit(LeadfieulleError("Failed to load fieulle: ${result.toString()}"));
      }
    });
  }
}

////// cancel transaction bloc///////
// class CancelTransactionBloc extends Bloc<DashbordEvent, DashbordState> {
//   final DashRepo _dashRepo;

//   CancelTransactionBloc(this._dashRepo)
//       : super(CancelTransactionLoadingState()) {
//     on<DoCancelTransactionEvent>((event, emit) async {
//       emit(CancelTransactionLoadingState());
//       final result = await _dashRepo.cancelTransaction(
//         event.transactionId,
//       );
//       print(result);
//       if (result == true) {
//         emit(CancelTransactionSuccessState());
//       } else {
//         emit(CancelTransactionErrorState("cancel error"));
//       }
//     });
//   }
// }
