import 'package:dartz/dartz.dart';
import 'package:ruralconx/data/repositories/user_repository_impl.dart';
import 'package:ruralconx/domain/entities/profile.dart';
import 'package:ruralconx/domain/repositories/user_repository.dart';

class GetUserUseCase {

  final UserRepository _repository = UserRepositoryImpl();

  Future<Either<Fail, Profile>> execute(String? id) async {
    Profile? user = await _repository.getUser(id);
    if (user != null) {
      return Right(user);
    }
    else {
      return Left(Fail(""));
    }
  }

}