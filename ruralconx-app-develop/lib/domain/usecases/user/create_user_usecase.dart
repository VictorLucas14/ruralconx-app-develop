import 'package:dartz/dartz.dart';
import 'package:ruralconx/data/repositories/user_repository_impl.dart';
import 'package:ruralconx/domain/repositories/user_repository.dart';

class CreateUserUseCase {

  final UserRepository _repository = UserRepositoryImpl();

  Future<Either<Fail, bool>> execute(String? id, String? name, String? email, String? dateOfBirth) async {
    var response = await _repository.createUser(id, name, email, dateOfBirth);
    if (response) {
      return const Right(true);
    } else {
      return Left(Fail(""));
    }
  }

}