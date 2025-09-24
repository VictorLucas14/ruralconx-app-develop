import 'package:flutter/material.dart';
import 'package:ruralconx/domain/entities/profile.dart';
import 'package:ruralconx/utils/icons.dart';

class Constants {

  static Profile emptyProfile = Profile(id: "", name: "", email: "", dateOfBirth: "", gender: "", sector: "", image: "", location: "");

  static const double navBarRadius = 30;

  static const String defaultSpace = "assets/images/default_space.jpg";
  static const String defaultEvent = "assets/images/default_event.jpg";
  static const String defaultUser = "assets/images/default_user.png";

  static const int suggestionFav = 1;
  static const int suggestionHistory = 2;

  static const Map<String, IconData> icons = {
    'coffee': AppIcons.coffee,
    'food': AppIcons.food,
  };

  /// Camera
  static const int imageMaxWidth = 1080;
  static const int imageMaxHeight = 1080;
  static const int compressionQuality = 75;

}