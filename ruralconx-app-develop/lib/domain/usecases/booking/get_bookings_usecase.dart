import 'package:dartz/dartz.dart';
import 'package:ruralconx/data/repositories/user_repository_impl.dart';
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/repositories/user_repository.dart';

class GetBookingsUseCase {

  final UserRepository _repository = UserRepositoryImpl();

  Future<Either<Fail, List<Booking>>> execute(String? id) async {
    List<Booking> list = await _repository.getUserBookings(id);
    if (list != null) {
      return Right(list);
    }
    else {
      return Left(Fail(""));
    }
  }

}