import 'package:bloc/bloc.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_event.dart';
import 'package:usmile/bloc/bloc_user/user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserService _repoUserService;
  UserBloc(this._repoUserService) : super(InUserState()) {
    on<DogetUserEvent>((event, emit) async {
      final result = await _repoUserService.getUserDetails();
      emit(UserLoadingState());
      if (result != "") {
        emit(UserSuccState(user: result));
      } else {
        emit(ErrorUserState("Failed to load fieulle: ${result.toString()}"));
      }
    });
  }
}
