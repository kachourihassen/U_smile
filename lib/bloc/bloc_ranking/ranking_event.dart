import 'package:equatable/equatable.dart';

abstract class RankingEvent extends Equatable {}

class DoGlobalRankingEvent extends RankingEvent {
  @override
  List<Object?> get props => [];
}

class DoRegionRankingEvent extends RankingEvent {
  @override
  List<Object?> get props => [];
}
