part of 'login_bloc.dart';

abstract class LoginEvent extends Equatable {

  const LoginEvent();

  @override
  List<Object?> get props => [];
}

class InitLoginBloc extends LoginEvent {

  const InitLoginBloc();

  @override
  List<Object> get props => [];
}

class SignIn extends LoginEvent {

  final String? email;
  final String? password;

  const SignIn({this.email, this.password});

  @override
  List<Object?> get props => [email, password];
}
