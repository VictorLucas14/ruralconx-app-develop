import 'package:flutter/material.dart';

class Profile {

  String? id;
  String? name;
  String? email;
  String? dateOfBirth;
  String? gender;
  String? sector;
  String? image;
  String? location;

  Profile({
    required this.id,
    required this.name,
    required this.email,
    required this.dateOfBirth,
    required this.gender,
    required this.sector,
    required this.image,
    required this.location,
  });

  factory Profile.fromMap(String? id, Map<String, dynamic> map) {
    return Profile(
      id: id,
      name: map['name'],
      email: map['email'],
      dateOfBirth: map['dateOfBirth'],
      gender: map['gender'],
      sector: map['sector'],
      image: map['image'],
      location: map['location'],
    );
  }

  @override
  String toString() {
    return 'User {email: $email}';
  }

}