import 'package:meta/meta.dart';

@immutable
abstract class UserEvent {}

class DogetUserEvent extends UserEvent {
  List<Object?> get props => [];
}
