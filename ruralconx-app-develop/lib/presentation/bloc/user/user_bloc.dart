import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/entities/profile.dart';
import 'package:ruralconx/domain/usecases/user/create_user_usecase.dart';
import 'package:ruralconx/domain/usecases/user/delete_user_usecase.dart';
import 'package:ruralconx/domain/usecases/booking/get_bookings_usecase.dart';
import 'package:ruralconx/domain/usecases/user/get_user_usecase.dart';
import 'package:ruralconx/domain/usecases/user/update_user_usecase.dart';
import 'package:ruralconx/domain/usecases/user/upload_user_image_usecase.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/utils/session.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {

  final CreateUserUseCase _createUserUseCase = CreateUserUseCase();
  final GetUserUseCase _getUserUseCase = GetUserUseCase();
  final UpdateUserUseCase _updateUserUseCase = UpdateUserUseCase();
  final DeleteUserUseCase _deleteUserUseCase = DeleteUserUseCase();
  final UploadUserImageUseCase _uploadUserImageUseCase = UploadUserImageUseCase();

  UserBloc(): super(Loaded()) {
    on<InitUserBloc>(_onInit);
    on<CreateUser>(_onCreateUser);
    on<GetUser>(_onGetUser);
    on<UpdateUser>(_onUpdateUser);
    on<DeleteUser>(_onDeleteUser);
    on<UploadUserImage>(_onUploadUserImage);
  }

  Future<void> _onInit(InitUserBloc event, Emitter<UserState> emit) async {
    emit(Loaded());
  }

  Future<void> _onCreateUser(CreateUser event, Emitter<UserState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(CreateUserLoading());
    try {
      final result = await _createUserUseCase.execute(event.id, event.name, event.email, event.dateOfBirth);
      result.fold(
          (failure) {
            emit(CreateUserFailure());
          },
          (success) {
            emit(CreateUserSuccess());
          }
      );
    } catch (error) {
      Log.info("Error in _onCreateUser: " + error.toString());
      emit(CreateUserFailure());
    }
  }

  Future<void> _onGetUser(GetUser event, Emitter<UserState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(GetUserLoading());
    try {
      final result = await _getUserUseCase.execute(event.id);
      result.fold(
          (failure) {
            emit(GetUserFailure());
          },
          (user) {
            emit(GetUserSuccess(user));
          }
      );
    } catch (error) {
      Log.info("Error in _onGetUser: " + error.toString());
      emit(GetUserFailure());
    }
  }

  Future<void> _onUpdateUser(UpdateUser event, Emitter<UserState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(UpdateUserLoading());
    try {
      final result = await _updateUserUseCase.execute(Session.profile.id, event.changes);
      result.fold(
          (failure) {
            emit(UpdateUserFailure());
          },
          (success) {
            emit(UpdateUserSuccess());
          }
      );
    } catch (error) {
      Log.info("Error in _onUpdateUser: " + error.toString());
      emit(UpdateUserFailure());
    }
  }

  Future<void> _onDeleteUser(DeleteUser event, Emitter<UserState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(DeleteUserLoading());
    try {
      final result = await _deleteUserUseCase.execute();
      result.fold(
          (failure) {
            emit(DeleteUserFailure());
          },
          (success) {
            emit(DeleteUserSuccess());
          }
      );
    } catch (error) {
      Log.info("Error in _onDeleteUser: " + error.toString());
      emit(DeleteUserFailure());
    }
  }

  Future<void> _onUploadUserImage(UploadUserImage event, Emitter<UserState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(UploadUserImageLoading());
    try {
      final result = await _uploadUserImageUseCase.execute(Session.profile.id, event.imagePath);
      result.fold(
          (failure) {
            emit(UploadUserImageFailure());
          },
          (success) {
            emit(UploadUserImageSuccess());
          }
      );
    } catch (error) {
      Log.info("Error in _onUploadUserImage: " + error.toString());
      emit(DeleteUserFailure());
    }
  }

}
