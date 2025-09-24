part of 'register_bloc.dart';

abstract class RegisterState extends Equatable {

  const RegisterState();

  @override
  List<Object> get props => [];
}

class Loaded extends RegisterState { }

/// SIGN UP

class SignUpLoading extends RegisterState { }

class SignUpFailure extends RegisterState {

  final RegisterError error;

  const SignUpFailure(this.error);

  @override
  List<Object> get props => [error];
}

class SignUpSuccess extends RegisterState {

  final String userId;

  const SignUpSuccess(this.userId);

  @override
  List<Object> get props => [userId];
}
