part of 'register_bloc.dart';

abstract class RegisterEvent extends Equatable {
  const RegisterEvent();

  @override
  List<Object?> get props => [];
}

class InitRegisterBloc extends RegisterEvent {

  const InitRegisterBloc();

  @override
  List<Object> get props => [];
}

class SignUp extends RegisterEvent {

  final String? name;
  final String? email;
  final String? dateOfBirth;
  final String? password;
  final String? confirmation;
  final bool? terms;

  const SignUp({this.name, this.email, this.dateOfBirth, this.password, this.confirmation, this.terms});

  @override
  List<Object?> get props => [name, email, dateOfBirth, password, confirmation, terms];
}
