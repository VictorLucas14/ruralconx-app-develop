import 'package:ruralconx/domain/entities/facility.dart';
import 'package:ruralconx/utils/icons.dart';

class FacilitiesDatabase {

  static final List<Facility> facilities = [
    Facility(1, AppIcons.bathroom, "Bathroom"),
    Facility(2, AppIcons.wifi, "Wifi"),
    Facility(3, AppIcons.coffee, "Coffee"),
    Facility(4, AppIcons.food, "Food"),
    Facility(5, AppIcons.ac, "AC"),
    Facility(6, AppIcons.heater, "Heater"),
    Facility(7, AppIcons.heater, "Microwave"),
  ];

  static Facility? getFacility(String name) {
    switch(name) {
      case "Bathroom": return facilities[0];
      case "WiFi": return facilities[1];
      case "Coffee": return facilities[2];
      case "Food": return facilities[3];
      case "AC": return facilities[4];
      case "Heater": return facilities[5];
      case "Microwave": return facilities[6];
    }
    return null;
  }

}