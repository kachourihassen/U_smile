import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
abstract class BlocParrainageEvent extends Equatable {}

///// Parrainage /////
class DoParrainageEvent extends BlocParrainageEvent {
  final String? email;
  final String? phone;
  final String? sex;
  final String? lastName;
  final String? firstName;
  final String? dateOfBirth;
  final String? language;
  final List<int>? interestedIn;

  DoParrainageEvent({
    this.email,
    this.phone,
    this.sex,
    this.lastName,
    this.firstName,
    this.dateOfBirth,
    this.language,
    this.interestedIn,
  });

  @override
  List<Object?> get props =>
      [sex, lastName, firstName, dateOfBirth, interestedIn, language];
}

///// Mix Partner /////
class DoMixPartnerdashEvent extends BlocParrainageEvent {
  @override
  List<Object?> get props => [];
}
