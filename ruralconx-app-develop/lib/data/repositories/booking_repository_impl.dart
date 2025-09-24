import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/entities/seat.dart';
import 'package:intl/intl.dart';
import 'package:ruralconx/domain/repositories/booking_repository.dart';

class BookingRepositoryImpl implements BookingRepository {

  final FirebaseFirestore db = FirebaseFirestore.instance;

  @override
  Future<List<Seat>> getSeatsFromSpace(String? spaceId) async {
    List<Seat> result = [];

    await db.collection("spaces/$spaceId/seats").get().then((event) {
      for (var doc in event.docs) {
        result.add(Seat.fromJson(doc.id, doc.data()));
      }
    });

    return result;
  }

  @override
  Future<int> getBookingForDate(String? spaceId, String? seatId, DateTime dateTime) async {
    int occupied = 0;

    await db.collection("spaces/$spaceId/seats/$seatId/booking").where("reservationDate", isEqualTo: DateFormat('dd/MM/yyyy').format(dateTime)).get().then((event) {
      occupied = event.docs.length;
    });

    return occupied;
  }

  @override
  Future<bool> saveBookingInProfile(List<Booking>? bookings) async {
    try {
      for (Booking booking in bookings!) {
        await db.collection('users/${booking.userId}/bookings').doc().set({
          'spaceId': booking.spaceId,
          'spaceName': booking.spaceName,
          'spaceImage': booking.spaceImage,
          'creationDate': booking.creationDate,
          'reservationDate': booking.reservationDate,
          'userId': booking.userId,
          'isPaid': booking.isPaid
        });
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> saveBookingInSpace(List<Booking>? bookings) async {
    try {
      for (Booking booking in bookings!) {
        await db.collection('spaces/${booking.spaceId}/seats/${booking.seatId}/bookings').doc().set({
          'spaceId': booking.spaceId,
          'spaceName': booking.spaceName,
          'spaceImage': booking.spaceImage,
          'creationDate': booking.creationDate,
          'reservationDate': booking.reservationDate,
          'userId': booking.userId,
          'isPaid': booking.isPaid
        });
      }
      return true;
    } catch (e) {
      return false;
    }
  }

}