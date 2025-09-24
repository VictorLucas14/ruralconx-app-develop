import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ruralconx/domain/entities/event.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/domain/usecases/event/get_all_events_usecase.dart';
import 'package:ruralconx/domain/usecases/map/get_nearby_spaces_usecase.dart';
import 'package:ruralconx/utils/log.dart';

part 'event_event.dart';
part 'event_state.dart';

class EventBloc extends Bloc<EventEvent, EventState> {

  final GetAllEventsUseCase _getAllEventsUseCase = GetAllEventsUseCase();

  EventBloc() : super(GetAllEventsLoading()) {
    on<GetAllEvents>(_onGetAllEvents);
  }

  Future<void> _onGetAllEvents(GetAllEvents event, Emitter<EventState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(GetAllEventsLoading());
    try {
      final result = await _getAllEventsUseCase.execute();
      result.fold(
          (failure) {
            emit(GetAllEventsFailure());
          },
          (events) {
            emit(GetAllEventsSuccess(events: events));
          }
      );
    } catch (error) {
      Log.info("Error in _onGetAllEvents: " + error.toString());
      emit(GetAllEventsFailure());
    }
  }

}
