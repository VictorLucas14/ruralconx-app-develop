import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/domain/entities/seat.dart';
import 'package:ruralconx/domain/usecases/booking/create_booking_usecase.dart';
import 'package:ruralconx/domain/usecases/booking/get_bookings_usecase.dart';
import 'package:ruralconx/domain/usecases/booking/get_num_reserves_usecase.dart';
import 'package:ruralconx/domain/usecases/booking/get_seats_usecase.dart';
import 'package:ruralconx/domain/usecases/booking/save_booking_usecase.dart';
import 'package:ruralconx/utils/log.dart';

part 'booking_event.dart';
part 'booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {

  final GetSeatsUseCase _getSeatsUseCase = GetSeatsUseCase();
  final GetNumReservesUseCase _getNumReservesUseCase = GetNumReservesUseCase();
  final CreateBookingUseCase _createBookingUseCase = CreateBookingUseCase();
  final GetBookingsUseCase _getBookingsUseCase = GetBookingsUseCase();
  final SaveBookingUseCase _saveBookingUseCase = SaveBookingUseCase();

  BookingBloc() : super(GetSeatsLoading()) {
    on<InitBookingBloc>(_onInit);
    on<GetSeats>(_onGetSeats);
    on<CheckSeats>(_onCheckSeats);
    on<ReserveSeats>(_onReserveSeats);
    on<GetBookings>(_onGetBookings);
    on<SaveBooking>(_onSaveBooking);
  }

  Future<void> _onInit(InitBookingBloc event, Emitter<BookingState> emit) async {
    emit(Loaded());
  }

  Future<void> _onGetSeats(GetSeats event, Emitter<BookingState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(GetSeatsLoading());
    try {
      final result = await _getSeatsUseCase.execute(event.spaceId);

      result.fold(
          (failure) {
            emit(GetSeatsFailure());
          },
          (list) {
            emit(GetSeatsSuccess(seats: list));
          }
      );

    } catch (error) {
      Log.info("Error in _onGetSeats: " + error.toString());
      emit(GetSeatsFailure());
    }
  }

  Future<void> _onCheckSeats(CheckSeats event, Emitter<BookingState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(CheckSeatsLoading());
    try {
      final result = await _getNumReservesUseCase.execute(event.spaceId, event.seats!, event.ignoreOccupied);
      result.fold(
          (seat) {
            emit(CheckSeatsFailure(seat: seat));
          },
          (success) {
            emit(CheckSeatsSuccess());
          }
      );
    } catch (error) {
      Log.info("Error in _onCheckSeats: " + error.toString());
      emit(GetSeatsFailure());
    }
  }

  Future<void> _onReserveSeats(ReserveSeats event, Emitter<BookingState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(ReserveSeatsLoading());
    try {
      final result = await _createBookingUseCase.execute(event.spaceId, event.seats!);
      result.fold(
          (failure) {
            emit(ReserveSeatsFailure());
          },
          (list) {
            emit(ReserveSeatsSuccess(bookings: list));
          }
      );
    } catch (error) {
      Log.info("Error in _onReserveSeats: " + error.toString());
      emit(ReserveSeatsFailure());
    }
  }

  Future<void> _onGetBookings(GetBookings event, Emitter<BookingState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(GetBookingsLoading());
    try {
      final result = await _getBookingsUseCase.execute(event.userId);
      result.fold(
          (failure) {
            emit(GetBookingsFailure());
          },
          (bookings) {
            emit(GetBookingsSuccess(bookings));
          }
      );
    } catch (error) {
      Log.info("Error in _onGetBookings: " + error.toString());
      emit(GetBookingsFailure());
    }
  }

  Future<void> _onSaveBooking(SaveBooking event, Emitter<BookingState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(SaveBookingLoading());
    try {
      final result = await _saveBookingUseCase.execute(event.bookings);
      result.fold(
          (failure) {
            emit(SaveBookingFailure());
          },
          (success) {
            emit(SaveBookingSuccess());
          }
      );
    } catch (error) {
      Log.info("Error in _onSaveBooking: " + error.toString());
      emit(SaveBookingFailure());
    }
  }

}
