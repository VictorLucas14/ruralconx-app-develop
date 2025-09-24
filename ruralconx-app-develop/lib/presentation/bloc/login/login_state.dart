part of 'login_bloc.dart';

abstract class LoginState extends Equatable {

  const LoginState();

  @override
  List<Object> get props => [];
}

class Loaded extends LoginState { }

/// SIGN IN

class SignInLoading extends LoginState { }

class SignInFailure extends LoginState {

  final LoginError error;

  const SignInFailure(this.error);

  @override
  List<Object> get props => [error];
}

class SignInSuccess extends LoginState { }
