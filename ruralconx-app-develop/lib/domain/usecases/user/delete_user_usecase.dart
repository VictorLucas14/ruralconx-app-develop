import 'package:dartz/dartz.dart';

class DeleteUserUseCase {

  Future<Either<Fail, bool>> execute() async {
    return const Right(true);
  }

}