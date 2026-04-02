import 'package:bloc/bloc.dart';
import 'package:usmile/bloc/bloc_profie/bloc_profie_event.dart';
import 'package:usmile/bloc/bloc_profie/bloc_profie_state.dart';
import 'package:usmile/bloc/bloc_profie/repo_profile.dart';

////////////////////////// ProfileBloc
class ProfileBloc extends Bloc<BlocProfileEvent, BlocProfileState> {
  final UpdateProfileStep1ApiService _profileRepo;

  ProfileBloc(this._profileRepo) : super(ProfileLoading()) {
    on<DoProfileEvent>((event, emit) async {
      emit(ProfileLoading());
      final result = await _profileRepo.updateUserProfile(
        event.lastName,
        event.firstName,
        event.birthDate,
        event.sex,
      );
      if (result == "authentication.profile_update_success") {
        emit(ProfileSuccessful());
      } else {
        emit(ProfileError("Error to updzte your profile"));
      }
    });
  }
}

////////////////////////// AdressBloc
class ProfileadressBloc extends Bloc<BlocProfileEvent, BlocProfileState> {
  final UpdateProfileStep1ApiService _profileadressRepo;

  ProfileadressBloc(this._profileadressRepo) : super(ProfileadressLoading()) {
    on<DoProfileadressEvent>((event, emit) async {
      emit(ProfileLoading());
      final result = await _profileadressRepo.updateUserProfileAdress(
        event.habitation_type,
        event.number,
        event.stage,
        event.box,
        event.zip_code_id,
        event.address,
      );
      if (result == "authentication.profile_update_success") {
        emit(ProfileadressSuccessful());
      } else {
        emit(ProfileadressError("Error to updzte your profile adress"));
      }
    });
  }
}

////////////////////////// binBloc
class ProfileibanbicBloc extends Bloc<BlocProfileEvent, BlocProfileState> {
  final UpdateProfileStep1ApiService _profileibanbicRepo;

  ProfileibanbicBloc(this._profileibanbicRepo)
      : super(ProfileibanbicLoading()) {
    on<DoProfileibanbicEvent>((event, emit) async {
      emit(ProfileibanbicLoading());
      final result = await _profileibanbicRepo.updateUserProfileibanbic(
        event.iban,
        event.bic,
      );
      if (result == "authentication.profile_update_success") {
        emit(ProfileibanbicSuccessful());
      } else {
        emit(ProfileibanbicError("Error to updzte your profile ibanbicBloc"));
      }
    });
  }
}

////////////////////////// CinBloc
class ProfilecinBloc extends Bloc<BlocProfileEvent, BlocProfileState> {
  final UpdateProfileStep1ApiService _profilecinRepo;

  ProfilecinBloc(this._profilecinRepo) : super(ProfilecinLoading()) {
    on<DoProfilecinEvent>((event, emit) async {
      emit(ProfilecinLoading());
      final result = await _profilecinRepo.uploadImages(
        event.cinRectoImageBase64,
        event.cinVersoImageBase64,
        event.selfieImageBase64,
        event.cin,
      );
      if (result == "authentication.profile_update_success") {
        emit(ProfilecinSuccessful());
      } else {
        emit(ProfilecinError("Error to updzte your profile ibanbicBloc"));
      }
    });
  }
}










 ////////////////////////// CinBloc