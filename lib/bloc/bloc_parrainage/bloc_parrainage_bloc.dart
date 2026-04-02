import 'package:bloc/bloc.dart';
import 'package:usmile/bloc/bloc_parrainage/bloc_parrainage_event.dart';
import 'package:usmile/bloc/bloc_parrainage/bloc_parrainage_state.dart';
import 'package:usmile/bloc/bloc_parrainage/repo_parrainage.dart';

class BlocParrainageBloc
    extends Bloc<BlocParrainageEvent, BlocParrainageState> {
  final ParrainageApiService _parrainageRepo;
  BlocParrainageBloc(this._parrainageRepo) : super(InBlocParrainageState()) {
    on<DoParrainageEvent>((event, emit) async {
      emit(BlocParrainageLoading());
      final result = await _parrainageRepo.createSponsor(
          event.email,
          event.phone,
          event.sex,
          event.lastName,
          event.firstName,
          event.dateOfBirth,
          event.language,
          event.interestedIn);

      if (result == "Sponsor created successfully") {
        emit(BlocParrainageSuccessful());
      } else {
        emit(ErrorBlocParrainageState("Missing index not found"));
      }
    });
  }
}

class MixPartnerDashbordBloc
    extends Bloc<BlocParrainageEvent, BlocParrainageState> {
  final ParrainageApiService _parrainageRepo;
  MixPartnerDashbordBloc(this._parrainageRepo) : super(MixPartnerInitial()) {
    /////// MixPartnerList ///////
    on<DoMixPartnerdashEvent>((event, emit) async {
      final result = await _parrainageRepo.fetchMixPartnerData();
      emit(MixPartnerLoading());
      if (result != "") {
        emit(MixPartnerSuccess(mixpartner: result));
      } else {
        emit(MixPartnerError(
            "Failed to load MixPartnerList: ${result.toString()}"));
      }
    });
  }
}
