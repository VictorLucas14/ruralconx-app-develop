import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/entities/seat.dart';

abstract class BookingRepository {

  Future<List<Seat>> getSeatsFromSpace(String? spaceId);

  Future<int> getBookingForDate(String? spaceId, String? seatId, DateTime dateTime);

  Future<bool> saveBookingInSpace(List<Booking>? bookings);

  Future<bool> saveBookingInProfile(List<Booking>? bookings);

}