import 'package:dartz/dartz.dart';
import 'package:ruralconx/data/repositories/booking_repository_impl.dart';
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/repositories/booking_repository.dart';

class SaveBookingUseCase {

  final BookingRepository _repository = BookingRepositoryImpl();

  Future<Either<Fail, bool>> execute(List<Booking>? bookings) async {
    var userResponse = await _repository.saveBookingInProfile(bookings);
    var spaceResponse = await _repository.saveBookingInSpace(bookings);
    if (userResponse && spaceResponse) {
      return const Right(true);
    }
    return Left(Fail(""));
  }

}