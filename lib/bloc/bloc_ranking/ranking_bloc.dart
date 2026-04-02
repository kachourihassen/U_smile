import 'package:bloc/bloc.dart';
import 'package:usmile/bloc/bloc_ranking/ranking_event.dart';
import 'package:usmile/bloc/bloc_ranking/ranking_state.dart';
import 'package:usmile/bloc/bloc_ranking/repo_ranking.dart';

class RankingGlobalBloc extends Bloc<RankingEvent, RankingState> {
  final RankingApiService _rankingApiService;
  RankingGlobalBloc(this._rankingApiService) : super(InRankingGlobalState()) {
    on<DoGlobalRankingEvent>((event, emit) async {
      final result = await _rankingApiService.fetchGlobalRanking();

      emit(LoadingRankingGlobalState());
      if (result != "") {
        emit(SuccessRankingGlobalState(regionalrankingmodel: result));
      } else {
        emit(ErrorRankingGlobalState("Failed to load regional ranking"));
      }
    });
  }
}

class RankingRegionBloc extends Bloc<RankingEvent, RankingState> {
  final RankingApiService _rankingApiService;
  RankingRegionBloc(this._rankingApiService) : super(InRankingRegionState()) {
    on<DoRegionRankingEvent>((event, emit) async {
      final result = await _rankingApiService.fetchRegionalRanking();
      print("Bloc result $result");
      emit(LoadingRankingRegionState());

      if (result != "") {
        emit(SuccessRankingRegionState(regionalrankingmodel: result));
      } else {
        emit(ErrorRankingRegionState("Failed to load Region ranking"));
      }
    });
  }
}
