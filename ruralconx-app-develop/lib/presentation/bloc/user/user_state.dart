part of 'user_bloc.dart';

abstract class UserState extends Equatable {

  const UserState();

  @override
  List<Object> get props => [];
}

class Loaded extends UserState { }

/// CREATE USER

class CreateUserLoading extends UserState { }

class CreateUserFailure extends UserState { }

class CreateUserSuccess extends UserState { }

/// GET USER

class GetUserLoading extends UserState { }

class GetUserFailure extends UserState { }

class GetUserSuccess extends UserState {

  final Profile user;

  const GetUserSuccess(this.user);

}

/// UPDATE USER

class UpdateUserLoading extends UserState { }

class UpdateUserFailure extends UserState { }

class UpdateUserSuccess extends UserState { }

/// DELETE USER

class DeleteUserLoading extends UserState { }

class DeleteUserFailure extends UserState { }

class DeleteUserSuccess extends UserState { }

/// UPLOAD USER IMAGE

class UploadUserImageLoading extends UserState { }

class UploadUserImageFailure extends UserState { }

class UploadUserImageSuccess extends UserState { }
