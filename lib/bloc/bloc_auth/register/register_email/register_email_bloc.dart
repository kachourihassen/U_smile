import 'package:bloc/bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:usmile/bloc/bloc_auth/register/register_email/register_email_event.dart';
import 'package:usmile/bloc/bloc_auth/register/register_email/register_email_state.dart';
import 'package:usmile/bloc/bloc_auth/register/register_email/repo_register_email.dart';
import 'package:usmile/models/send_verif.dart';

class BlocRegEmailBloc extends Bloc<BlocRegEmailEvent, BlocRegEmailState> {
  final RegEmailRepo _regRepo;

  BlocRegEmailBloc(this._regRepo) : super(RegEmailLoading()) {
    on<RegEmailEvent>((event, emit) async {
      emit(RegEmailLoading());
      final result = await _regRepo.registerUser(
          event.email, event.password, event.confirmpassword);
      if (result == "authentication.register_success") {
        // Save credentials after successful login
        await saveCredentials(
            event.email.toString(), event.password.toString());
        emit(RegEmailSuccessful());
      } else {
        emit(RegEmailError("Missing password OR user all ready exist"));
      }
    });

    on<RegEmailVerifCodeEvent>((event, emit) async {
      emit(RegEmailLoading());
      final result = await _regRepo.sendVerificationCode(
        event.token,
        event.type,
      );
      if (result == "authentication.verification_code_success") {
        emit(RegEmailVerSuccessful());
      } else {
        emit(RegEmailVerError("Missing Token OR Type"));
      }
    });

    on<RegEmailConfCodeEvent>((event, emit) async {
      emit(RegEmailLoading());
      final result = await _regRepo.confcodeProfile(
        event.token,
        event.code,
        event.email,
        event.type,
      );
      final res = Verif.fromJson(result);

      if (res.message == "authentication.verification_success") {
        emit(RegEmailSuccCode());
      } else {
        emit(RegEmailConfError("Missing Token OR Type"));
      }
    });

    on<RegEmailSuccCreateProfEvent>((event, emit) async {
      emit(RegEmailLoading());
      final result = await _regRepo.createUserProfileEmail(
        event.token,
        event.lastName,
        event.firstName,
        event.birthDate,
        event.sex,
        event.email,
        event.base64Image,
      );
      final res = Verif.fromJson(result);

      if (res.message == "authentication.navigate_to_verif_email") {
        emit(RegEmailSuccCreateProf());
      } else {
        emit(RegEmailCreateProfError("Error"));
      }
    });
  }
}

Future<void> saveCredentials(String email, String password) async {
  final storage = FlutterSecureStorage();

  // Read existing credentials
  String? storedEmail = await storage.read(key: 'email');
  String? storedPassword = await storage.read(key: 'password');

  // Check if the new email or password is different from the stored ones
  if (storedEmail != email || storedPassword != password) {
    // Update the storage with the new email and password
    await storage.write(key: 'email', value: email);
    await storage.write(key: 'password', value: password);

    print('Credentials updated in secure storage.');
  } else {
    print('Credentials unchanged.');
  }
}
