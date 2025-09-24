part of 'booking_bloc.dart';

abstract class BookingEvent extends Equatable {

  const BookingEvent();

  @override
  List<Object?> get props => [];
}

class InitBookingBloc extends BookingEvent {

  const InitBookingBloc();

  @override
  List<Object> get props => [];
}


class GetSeats extends BookingEvent {

  final String? spaceId;

  const GetSeats({this.spaceId});

  @override
  List<Object?> get props => [spaceId];
}

class CheckSeats extends BookingEvent {

  final String? spaceId;
  final List<Seat>? seats;
  final bool? ignoreOccupied;

  const CheckSeats({this.spaceId, this.seats, this.ignoreOccupied});

  @override
  List<Object?> get props => [spaceId, seats, ignoreOccupied];
}

class ReserveSeats extends BookingEvent {

  final Space? spaceId;
  final List<Seat>? seats;

  const ReserveSeats({this.spaceId, this.seats});

  @override
  List<Object?> get props => [spaceId, seats];
}

class GetBookings extends BookingEvent {

  final String? userId;

  const GetBookings({this.userId});

  @override
  List<Object?> get props => [userId];
}

class SaveBooking extends BookingEvent {

  final List<Booking>? bookings;

  const SaveBooking({this.bookings});

  @override
  List<Object?> get props => [bookings];
}
