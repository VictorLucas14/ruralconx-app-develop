import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ruralconx/data/repositories/auth_repository_impl.dart';
import 'package:ruralconx/domain/repositories/auth_repository.dart';
import 'package:ruralconx/presentation/bloc/login/login_error.dart';
import 'package:ruralconx/utils/extensions.dart';

class SignInUseCase {

  final AuthRepository _repository = AuthRepositoryImpl();

  Future<Either<LoginError, String>> execute(String email, String? password) async {

    if (email.isEmpty || password!.isEmpty) {
      return const Left(LoginError.EMPTY_FIELD);
    } else if (!email.isValidEmail()) {
      return const Left(LoginError.INVALID_EMAIL);
    } else if (password.length < 6) {
      return const Left(LoginError.INVALID_PASSWORD);
    }

    try {
      User user = (await _repository.signIn(email, password))!;
      if (user.emailVerified) {
        return Right(user.uid);
      } else {
        return const Left(LoginError.EMAIL_NOT_VERIFIED);
      }
    } on FirebaseAuthException catch (exception) {
      if (exception.code == "invalid-credential") {
        return const Left(LoginError.INVALID_CREDENTIALS);
      } else {
        return const Left(LoginError.ERROR_API);
      }
    }
  }

}