import 'package:bloc/bloc.dart';
import 'package:usmile/bloc/bloc_auth/loginGsm/bloc_auth_gsm_event.dart';
import 'package:usmile/bloc/bloc_auth/loginGsm/bloc_auth_gsm_state.dart';
import 'package:usmile/bloc/bloc_auth/loginGsm/repo_auth_gsm.dart';

class BlocAuthgsmBloc extends Bloc<BlocAuthGsmEvent, BlocAuthGsmState> {
  final AuthRepoGsm _authRepo;

  BlocAuthgsmBloc(this._authRepo) : super(AuthGsmLoading()) {
    on<LoginGsmEvent>((event, emit) async {
      emit(AuthGsmLoading());
      final result = await _authRepo.login(event.gsm, event.password);
      if (result == "authentication.login_success") {
        emit(AuthGsmSuccessful());
      } else {
        emit(AuthGsmError("Missing password OR user not found"));
      }
    });
  }
}
