part of 'event_bloc.dart';

abstract class EventState extends Equatable {

  const EventState();

  @override
  List<Object?> get props => [];
}

/// GET ALL EVENTS

class GetAllEventsLoading extends EventState { }

class GetAllEventsFailure extends EventState { }

class GetAllEventsSuccess extends EventState {

  final List<Event>? events;

  const GetAllEventsSuccess({this.events});

  @override
  List<Object?> get props => [events];
}
