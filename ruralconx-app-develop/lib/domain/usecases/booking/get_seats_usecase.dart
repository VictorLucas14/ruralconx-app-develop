import 'package:dartz/dartz.dart';
import 'package:ruralconx/data/repositories/booking_repository_impl.dart';
import 'package:ruralconx/domain/entities/seat.dart';
import 'package:ruralconx/domain/repositories/booking_repository.dart';

class GetSeatsUseCase {

  final BookingRepository _repository = BookingRepositoryImpl();

  Future<Either<Fail, List<Seat>>> execute(String? spaceId) async {
    List<Seat> list = await _repository.getSeatsFromSpace(spaceId);
    return Right(list);
  }

}