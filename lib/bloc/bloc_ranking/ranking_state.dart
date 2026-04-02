import 'package:equatable/equatable.dart';
import 'package:usmile/models/regional_ranking_model.dart';

abstract class RankingState extends Equatable {}

//////////////// Global Rinking /////////////////
/// Loading Global
class LoadingRankingGlobalState extends RankingState {
  @override
  List<Object?> get props => [];
}

/// Initialized Global
class InRankingGlobalState extends RankingState {
  @override
  List<Object> get props => [];
}

/// Error Global
class ErrorRankingGlobalState extends RankingState {
  final String? errorMessage;
  ErrorRankingGlobalState(this.errorMessage);
  @override
  List<Object?> get props => [errorMessage];
}

/// Success Global
class SuccessRankingGlobalState extends RankingState {
  final List<RegionalRankingModel>? regionalrankingmodel;
  SuccessRankingGlobalState({this.regionalrankingmodel});
  List<Object?> get props => [regionalrankingmodel];
}

//////////////// Region Rinking /////////////////
/// Initialized
class InRankingRegionState extends RankingState {
  @override
  List<Object> get props => [];
}

///Loading Region
class LoadingRankingRegionState extends RankingState {
  @override
  List<Object?> get props => [];
}

/// Error Region
class ErrorRankingRegionState extends RankingState {
  final String errorMessage;
  ErrorRankingRegionState(this.errorMessage);
  @override
  List<Object> get props => [errorMessage];
}

/// Success Region
class SuccessRankingRegionState extends RankingState {
  final List<RegionalRankingModel>? regionalrankingmodel;
  SuccessRankingRegionState({this.regionalrankingmodel});
  List<Object?> get props => [regionalrankingmodel];
}
