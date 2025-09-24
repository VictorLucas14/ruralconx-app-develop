part of 'booking_bloc.dart';

abstract class BookingState extends Equatable {

  const BookingState();

  @override
  List<Object?> get props => [];
}

class Loaded extends BookingState { }

/// GET SEATS

class GetSeatsLoading extends BookingState { }

class GetSeatsFailure extends BookingState { }

class GetSeatsSuccess extends BookingState {

  final List<Seat>? seats;

  const GetSeatsSuccess({this.seats});

  @override
  List<Object?> get props => [seats];
}

/// CHECK SEATS

class CheckSeatsLoading extends BookingState { }

class CheckSeatsFailure extends BookingState {

  final Seat? seat;

  const CheckSeatsFailure({this.seat});

  @override
  List<Object?> get props => [seat];
}

class CheckSeatsSuccess extends BookingState { }

/// RESERVE SEATS

class ReserveSeatsLoading extends BookingState { }

class ReserveSeatsFailure extends BookingState { }

class ReserveSeatsSuccess extends BookingState {

  final List<Booking>? bookings;

  const ReserveSeatsSuccess({this.bookings});

  @override
  List<Object?> get props => [bookings];
}

/// GET BOOKINGS

class GetBookingsLoading extends BookingState { }

class GetBookingsFailure extends BookingState { }

class GetBookingsSuccess extends BookingState {

  final List<Booking> bookings;

  const GetBookingsSuccess(this.bookings);

  @override
  List<Object> get props => [bookings];
}

/// SAVE BOOKINGS

class SaveBookingLoading extends BookingState { }

class SaveBookingFailure extends BookingState { }

class SaveBookingSuccess extends BookingState { }
