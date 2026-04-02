import 'package:bloc/bloc.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/register_gsm_event.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/register_gsm_state.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/repo_register_gsm.dart';
import 'package:usmile/models/send_verif.dart';

class BlocRegGsmBloc extends Bloc<BlocRegGsmEvent, BlocRegGsmState> {
  final RegGsmRepo _regRepogsm;

  BlocRegGsmBloc(this._regRepogsm) : super(RegGsmLoading()) {
    on<RegGsmEvent>((event, emit) async {
      emit(RegGsmLoading());
      final result = await _regRepogsm.registerUserGsm(
          event.gsm, event.password, event.confirmpassword);
      if (result == "authentication.register_success") {
        emit(RegGsmSuccessful());
      } else {
        emit(RegGsmError("Missing password OR user all ready exist"));
      }
    });

    on<RegGsmVerifCodeEvent>((event, emit) async {
      emit(RegGsmLoading());
      final result = await _regRepogsm.sendVerificationCodeGsm(
        event.token,
        event.type,
      );
      if (result == "authentication.verification_code_success") {
        emit(RegGsmVerSuccessful());
      } else {
        emit(RegGsmVerError("Missing Token OR Type"));
      }
    });

    on<RegGsmConfCodeEvent>((event, emit) async {
      emit(RegGsmLoading());
      final result = await _regRepogsm.verifyProfileWithGsm(
        event.token,
        event.code,
        event.gsm,
        event.type,
      );
      final res = Verif.fromJson(result);
      if (res.message == "authentication.verification_success") {
        emit(RegGsmSuccCodeEvent());
      } else {
        emit(RegGsmConfError("Missing Token OR Type"));
      }
    });

    on<RegGsmSuccCreateProfEvent>((event, emit) async {
      emit(RegGsmLoading());
      final result = await _regRepogsm.createUserProfileGsm(
        event.token,
        event.lastName,
        event.firstName,
        event.birthDate,
        event.sex,
        event.phone,
        event.base64Image,
      );
      final res = Verif.fromJson(result);

      if (res.message == "authentication.navigate_to_verif_phone") {
        emit(RegGsmSuccCreateProf());
      } else {
        emit(RegGsmCreateProfError("Error"));
      }
    });
  }
}