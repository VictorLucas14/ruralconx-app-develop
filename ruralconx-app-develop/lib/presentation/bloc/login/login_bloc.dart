import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ruralconx/domain/usecases/register/sign_in_usecase.dart';
import 'package:ruralconx/presentation/bloc/login/login_error.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/utils/session.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {

  final SignInUseCase _signInUseCase = SignInUseCase();

  LoginBloc() : super(Loaded()) {
    on<InitLoginBloc>(_onInit);
    on<SignIn>(_onSignIn);
  }

  Future<void> _onInit(InitLoginBloc event, Emitter<LoginState> emit) async {
    emit(Loaded());
  }

  Future<void> _onSignIn(SignIn event, Emitter<LoginState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(SignInLoading());
    try {
      final result = await _signInUseCase.execute(event.email!, event.password);
      result.fold(
          (failure) {
            emit(SignInFailure(failure));
          },
          (userId) {
            Session.profile.id = userId;
            emit(SignInSuccess());
          }
      );
    } catch (error) {
      Log.info("Error in _onSignIn: " + error.toString());
      emit(const SignInFailure(LoginError.ERROR_API));
    }
  }

}
