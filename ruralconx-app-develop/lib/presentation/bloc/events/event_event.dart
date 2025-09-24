part of 'event_bloc.dart';

abstract class EventEvent extends Equatable {

  const EventEvent();

  @override
  List<Object> get props => [];
}

class GetAllEvents extends EventEvent {

  const GetAllEvents();

  @override
  List<Object> get props => [];
}
