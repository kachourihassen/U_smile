import 'package:bloc/bloc.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/repo_forget_password.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/resetpassword_event.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/resetpassword_state.dart';
import 'package:usmile/models/send_verif.dart';

class BlocResetPassword
    extends Bloc<BlocResetPasswordEvent, ResetpasswordState> {
  final ForgetPassRepo _forgetPass;

  BlocResetPassword(this._forgetPass) : super(ForgetPasswordEmailLoading()) {
    on<ForgetPasswordEmailEvent>((event, emit) async {
      emit(ForgetPasswordEmailLoading());
      final result = await _forgetPass.resetPasswordSendEmail(event.email);
      final res = Verif.fromJson(result);
      if (res.message == "authentication.forgot_success") {
        emit(ForgetPasswordEmailSuccessful());
      } else {
        emit(ForgetPasswordEmailError("Not exist"));
      }
    });

    on<ForgetPasswordGsmEvent>((event, emit) async {
      emit(ForgetPasswordGsmLoading());
      final result = await _forgetPass.resetPasswordSendGsm(event.gsm);
      final res = Verif.fromJson(result);
      if (res.message == "authentication.forgot_success") {
        emit(ForgetPasswordGsmSuccessful());
      } else {
        emit(ForgetPasswordGsmError("Not exist"));
      }
    });

    on<ForgetPasswordVerifEvent>((event, emit) async {
      emit(ForgetPasswordVerifLoading());
      final result = await _forgetPass.verifyCode(event.code);

      if (result == "true") {
        emit(ForgetPasswordVerifSuccessful());
      } else {
        emit(ForgetPasswordVerifError("Wrong code"));
      }
    });

    on<ForgetPasswordChngEvent>((event, emit) async {
      emit(ForgetPasswordChngLoading());
      final result = await _forgetPass.resetPassword(
          event.code, event.password, event.confirmpassword);
      final res = Verif.fromJson(result);
      if (res.message == "authentication.reset_success") {
        emit(ForgetPasswordChngSuccessful());
      } else {
        emit(ForgetPasswordChngError("Missing password OR Confirm password"));
      }
    });
  }
}
