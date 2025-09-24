part of 'user_bloc.dart';

abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object?> get props => [];
}

class InitUserBloc extends UserEvent {

  const InitUserBloc();

  @override
  List<Object> get props => [];
}

class CreateUser extends UserEvent {

  final String? id;
  final String? name;
  final String? email;
  final String? dateOfBirth;

  const CreateUser({this.id, this.name, this.email, this.dateOfBirth});

  @override
  List<Object?> get props => [name, email, dateOfBirth];
}

class GetUser extends UserEvent {

  final String? id;

  const GetUser({this.id});

  @override
  List<Object?> get props => [id];
}

class UpdateUser extends UserEvent {

  final Map<String, String?>? changes;

  const UpdateUser({this.changes});

  @override
  List<Object?> get props => [changes];
}

class DeleteUser extends UserEvent {

  const DeleteUser();

  @override
  List<Object> get props => [];
}

class UploadUserImage extends UserEvent {

  final String? imagePath;

  const UploadUserImage({this.imagePath});

  @override
  List<Object?> get props => [imagePath];
}