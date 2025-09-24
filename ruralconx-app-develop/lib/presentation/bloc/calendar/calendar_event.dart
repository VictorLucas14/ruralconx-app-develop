part of 'calendar_bloc.dart';

abstract class CalendarEvent extends Equatable {

  const CalendarEvent();

  @override
  List<Object?> get props => [];
}

class Init extends CalendarEvent {

  final List<DateTime>? selectedDays;

  const Init({this.selectedDays});

  @override
  List<Object?> get props => [selectedDays];
}

/// SELECT DAY

class SelectDate extends CalendarEvent {

  final DateTime day;
  final List<Discount>? discounts;

  const SelectDate({required this.day, this.discounts});

  @override
  List<Object?> get props => [day, discounts];
}