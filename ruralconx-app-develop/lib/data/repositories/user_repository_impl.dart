import 'dart:collection';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/entities/profile.dart';
import 'package:ruralconx/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {

  final FirebaseFirestore db = FirebaseFirestore.instance;

  @override
  Future<bool> createUser(String? id, String? name, String? email, String? dateOfBirth) async {
    try {
      await db.collection('users').doc(id).set({
        'name': name,
        'email': email,
        'dateOfBirth': dateOfBirth,
        'gender': '',
        'image': '',
        'sector': '',
        'locations': List.empty()
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<Profile?> getUser(String? id) async {
    try {
      var userDoc = await db.collection("users").doc(id).get();
      if (userDoc.exists) {
        return Profile.fromMap(id, userDoc.data()!);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> updateUser(String? id, HashMap<String, String?>? changes) async {
    try {
      var userRef = db.collection('users').doc(id);
      await userRef.update(changes!);
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<List<Booking>> getUserBookings(String? id) async {
    List<Booking> bookings = [];
    await db.collection("users/$id/bookings").get().then((event) {
      for (var doc in event.docs) {
        bookings.add(Booking.fromJson(doc.id, doc.data()));
      }
    });
    return bookings;
  }

  @override
  Future<bool> deleteUser(String id) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<bool> uploadUserImage(String? id, String? imagePath) {
    // TODO: implement uploadUserImage
    throw UnimplementedError();
  }

}