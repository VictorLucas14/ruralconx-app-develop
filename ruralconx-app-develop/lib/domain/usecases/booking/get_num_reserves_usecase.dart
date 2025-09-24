import 'package:dartz/dartz.dart';
import 'package:ruralconx/data/repositories/booking_repository_impl.dart';
import 'package:ruralconx/domain/entities/seat.dart';
import 'package:ruralconx/domain/repositories/booking_repository.dart';

class GetNumReservesUseCase {

  final BookingRepository _repository = BookingRepositoryImpl();

  Future<Either<Seat, bool>> execute(String? spaceId, List<Seat> seats, bool? ignoreOccupied) async {

    List<DateTime> occupiedDays = [];

    for (Seat seat in seats) {
      for (DateTime dateTime in seat.selectedDays!) {
        int numReserves = await _repository.getBookingForDate(spaceId, seat.id, dateTime);
        if (numReserves >= seat.amount!) {
          occupiedDays.add(dateTime);
        }
      }
      if (occupiedDays.isNotEmpty && !ignoreOccupied!) {
        seat.occupiedDays = occupiedDays;
        return Left(seat);
      }
    }

    return const Right(true);
  }

}