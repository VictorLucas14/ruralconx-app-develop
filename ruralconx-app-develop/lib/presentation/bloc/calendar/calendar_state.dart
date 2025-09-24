part of 'calendar_bloc.dart';

abstract class CalendarState extends Equatable {

  const CalendarState();

  @override
  List<Object?> get props => [];
}

class Loaded extends CalendarState {

  const Loaded();

  @override
  List<Object> get props => [];
}

/// ON DAY SELECTED

class OnDateSelected extends CalendarState {

  final List<DateTime>? selectedDays;
  final Discount? currentDiscount;
  final String? discountMessage;
  final String? adviseMessage;

  const OnDateSelected({this.selectedDays, this.currentDiscount, this.discountMessage, this.adviseMessage});

  @override
  List<Object?> get props => [selectedDays];
}
