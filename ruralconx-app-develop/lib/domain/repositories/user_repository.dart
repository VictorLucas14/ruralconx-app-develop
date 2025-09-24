import 'dart:collection';

import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/entities/profile.dart';

abstract class UserRepository {

  Future<bool> createUser(String? id, String? name, String? email, String? dateOfBirth);

  Future<Profile?> getUser(String? id);

  Future<bool> updateUser(String? id, HashMap<String, String?>? changes);

  Future<bool> deleteUser(String id);

  Future<bool> uploadUserImage(String? id, String? imagePath);

  Future<List<Booking>> getUserBookings(String? id);

}