import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ruralconx/domain/usecases/register/sign_up_usecase.dart';
import 'package:ruralconx/presentation/bloc/register/register_error.dart';
import 'package:ruralconx/utils/log.dart';

part 'register_event.dart';
part 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {

  final SignUpUseCase _signUpUseCase = SignUpUseCase();

  RegisterBloc() : super(Loaded()) {
    on<InitRegisterBloc>(_onInit);
    on<SignUp>(_onSignUp);
  }

  Future<void> _onInit(InitRegisterBloc event, Emitter<RegisterState> emit) async {
    emit(Loaded());
  }

  Future<void> _onSignUp(SignUp event, Emitter<RegisterState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(SignUpLoading());
    try {
      final result = await _signUpUseCase.execute(event.name!, event.email, event.dateOfBirth, event.password, event.confirmation, event.terms);
      result.fold(
          (failure) {
            emit(SignUpFailure(failure));
          },
          (id) {
            emit(SignUpSuccess(id));
          }
      );
    } catch (error) {
      Log.info("Error in _onSignUp: " + error.toString());
      emit(const SignUpFailure(RegisterError.ERROR_API));
    }
  }

}
