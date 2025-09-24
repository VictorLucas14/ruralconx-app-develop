import 'dart:collection';
import 'package:dartz/dartz.dart';
import 'package:ruralconx/data/repositories/user_repository_impl.dart';
import 'package:ruralconx/domain/repositories/user_repository.dart';

class UpdateUserUseCase {

  final UserRepository _repository = UserRepositoryImpl();

  Future<Either<Fail, bool>> execute(String? id, Map<String, String?>? changes) async {
    bool response = await _repository.updateUser(id, changes as HashMap<String, String?>?);
    if (response) {
      return const Right(true);
    }
    else {
      return Left(Fail(""));
    }
  }

}