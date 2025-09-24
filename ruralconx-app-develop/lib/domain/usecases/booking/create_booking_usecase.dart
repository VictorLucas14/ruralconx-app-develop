import 'package:dartz/dartz.dart';
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/domain/entities/seat.dart';
import 'package:intl/intl.dart';
import 'package:ruralconx/utils/session.dart';

class CreateBookingUseCase {

  Future<Either<Fail, List<Booking>>> execute(Space? space, List<Seat> seats) async {
    List<Booking> bookings = [];

    for (Seat seat in seats) {
      if (seat.selectedDays!.isNotEmpty) {
        for (DateTime day in seat.selectedDays!) {
          if (!seat.occupiedDays!.contains(day)) {
            bookings.add(Booking(
                spaceId: space!.id,
                spaceName: space.name,
                spaceImage: space.images!.first,
                creationDate: DateFormat('dd/MM/yyyy').format(DateTime.now()),
                reservationDate: DateFormat('dd/MM/yyyy').format(day),
                userId: Session.profile.id,
                seatId: seat.id,
                seatPrice: seat.price,
                isPaid: true
            ));
          }
        }
      }
    }
    if (bookings.isNotEmpty) {
      return Right(bookings);
    }
    else {
      return Left(Fail(""));
    }
  }

}