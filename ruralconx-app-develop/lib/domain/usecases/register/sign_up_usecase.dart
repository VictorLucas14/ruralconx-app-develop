import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ruralconx/data/repositories/auth_repository_impl.dart';
import 'package:ruralconx/domain/repositories/auth_repository.dart';
import 'package:ruralconx/presentation/bloc/register/register_error.dart';
import 'package:ruralconx/utils/extensions.dart';

class SignUpUseCase {

  final AuthRepository _repository = AuthRepositoryImpl();

  Future<Either<RegisterError, String>> execute(String name, String? email, String? dateOfBirth, String? password, String? confirmation, bool? termsOk) async {

    if (name.isEmpty || email!.isEmpty || dateOfBirth!.isEmpty || password!.isEmpty || confirmation!.isEmpty) {
      return const Left(RegisterError.EMPTY_FIELD);
    } else if (!email.isValidEmail()) {
      return const Left(RegisterError.INVALID_EMAIL);
    } else if (password != confirmation) {
      return const Left(RegisterError.INVALID_CONFIRMATION);
    } else if (password.length < 6) {
      return const Left(RegisterError.INVALID_PASSWORD_LENGTH);
    } else if (!termsOk!) {
      return const Left(RegisterError.ERROR_TERMS);
    }

    try {
      var response = await _repository.signUp(email, password);
      if (response.user!.email == email) {
        return Right(response.user!.uid);
      } else {
        return const Left(RegisterError.ERROR_API);
      }
    } on FirebaseAuthException catch (exception) {
      if (exception.code == "email-already-in-use") {
        return const Left(RegisterError.EMAIL_IN_USE);
      } else {
        return const Left(RegisterError.ERROR_API);
      }
    }
  }

}