import 'package:dartz/dartz.dart';
import 'package:ruralconx/data/repositories/user_repository_impl.dart';
import 'package:ruralconx/domain/repositories/user_repository.dart';

class UploadUserImageUseCase {

  final UserRepository _repository = UserRepositoryImpl();

  Future<Either<Fail, bool>> execute(String? id, String? imagePath) async {
    var response = await _repository.uploadUserImage(id, imagePath);
    if (response) {
      return const Right(true);
    } else {
      return Left(Fail(""));
    }
  }

}