import 'package:bloc/bloc.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:usmile/bloc/bloc_auth/loginEmail/bloc_auth_email_event.dart';
import 'package:usmile/bloc/bloc_auth/loginEmail/bloc_auth_email_state.dart';
import 'package:usmile/bloc/bloc_auth/loginEmail/repo_auth_email.dart';
import 'package:usmile/bloc/notifications/add_device_token_repo.dart';


// class BlocAuthBloc extends Bloc<BlocAuthEvent, BlocAuthState> {
//   final AuthRepo _authRepo;

//   BlocAuthBloc(this._authRepo) : super(AuthLoading()) {
//     on<LoginEvent>((event, emit) async {
//       emit(AuthLoading());
//       final result = await _authRepo.login(event.email, event.password);
//       if (result == "authentication.login_success") {
//         emit(AuthSuccessful());
//       } else {
//         emit(AuthError("Missing password OR user not found"));
//       }
//     });
//   }
// }

class BlocAuthBloc extends Bloc<BlocAuthEvent, BlocAuthState> {
  final AuthRepo _authRepo;

  BlocAuthBloc(this._authRepo) : super(AuthLoading()) {
    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());
      final result = await _authRepo.login(event.email, event.password);
      if (result == "authentication.login_success") {
        // Save credentials after successful login
        await saveCredentials(
            event.email.toString(), event.password.toString());

        //get the device fcm token after successful login
        final String? fcmToken = await FirebaseMessaging.instance.getToken();
        print("FCM TOKEN : $fcmToken");

        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString('fcmToken', fcmToken ?? '');
        await AddDeviceFCMToken.sendFCMToken(fcmToken.toString());
        emit(AuthSuccessful());
      } else {
        emit(AuthError("Missing password OR user not found"));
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

class AuthHelper {
  static Future<void> loginWithStoredCredentials(BuildContext context) async {
    final storage = FlutterSecureStorage();
    Map<String, String?> credentials = await readCredentials(storage);

    if (credentials['email'] != null && credentials['password'] != null) {
      BlocProvider.of<BlocAuthBloc>(context).add(LoginEvent(
        email: credentials['email']!,
        password: credentials['password']!,
      ));
    } else {
      // Handle the case where email or password is not found in storage
    }
  }

  static Future<Map<String, String?>> readCredentials(
      FlutterSecureStorage storage) async {
    String? storedEmail = await storage.read(key: 'email');
    String? storedPassword = await storage.read(key: 'password');

    return {'email': storedEmail, 'password': storedPassword};
  }
}

Future<void> authenticateWithBiometrics(BuildContext context) async {
  final localAuth = LocalAuthentication();
  bool isAuthenticated = false;

  try {
    isAuthenticated = await localAuth.authenticate(
      localizedReason: 'Authenticate to access your account',
    );
  } catch (e) {
    print(e);
  }

  if (isAuthenticated) {
    print('Hello');

    await AuthHelper.loginWithStoredCredentials(context);
  } else {
    print('Biometric authentication failed or canceled');
  }
}
