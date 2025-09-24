import 'package:flutter/material.dart';

class OpeningHour {

  int? dayOfWeek;
  TimeOfDay? start;
  TimeOfDay? end;

  OpeningHour({this.dayOfWeek, this.start, this.end});

  factory OpeningHour.fromJson(int position, String times) {

    TimeOfDay start;
    TimeOfDay end;

    if (times.isEmpty) {
      start = const TimeOfDay(hour: 0, minute: 0);
      end = const TimeOfDay(hour: 0, minute: 0);
    }
    else {
      List<String> hours = times.split(" - ");
      String startHour = hours.first.split(":").first;
      String startMinute = hours.first.split(":").last;
      String endHour = hours.last.split(":").first;
      String endMinute = hours.last.split(":").last;
      start = TimeOfDay(hour: int.parse(startHour), minute: int.parse(startMinute));
      end = TimeOfDay(hour: int.parse(endHour), minute: int.parse(endMinute));
    }

    return OpeningHour(
      dayOfWeek: position,
      start: start,
      end: end,
    );
  }

  bool isClose() {
    return start == const TimeOfDay(hour: 0, minute: 0) && end == const TimeOfDay(hour: 0, minute: 0);
  }

  @override
  String toString() {
    return "$dayOfWeek → $start-$end";
  }

}